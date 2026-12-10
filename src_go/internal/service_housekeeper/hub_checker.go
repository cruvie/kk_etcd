package service_housekeeper

import (
	"context"
	"fmt"
	"log/slog"
	"net/http"
	"time"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	"gitee.com/cruvie/kk_kit/go/multi_lang/kk_id"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"google.golang.org/grpc"
	"google.golang.org/grpc/credentials/insecure"
	"google.golang.org/grpc/health/grpc_health_v1"
	"google.golang.org/grpc/metadata"
)

var runningCheck = make(map[string] /*UniqueKey*/ *checkT)

type checkT struct {
	ctx          context.Context
	cancel       context.CancelFunc
	registration *models.PBServiceRegistration
}

func startNewCheck(registration *models.PBServiceRegistration) {
	ctx, cancel := context.WithCancel(context.Background())
	checker := &checkT{
		ctx:          ctx,
		cancel:       cancel,
		registration: registration,
	}
	stopCheck(registration.UniqueKey())
	runningCheck[registration.UniqueKey()] = checker
	go checker.runCheck()
}

func stopCheck(uniqueKey string) {
	t, ok := runningCheck[uniqueKey]
	if !ok {
		return
	}
	t.cancel()
	delete(runningCheck, uniqueKey)
}

func (x *checkT) update(err error) {
	if err == nil {
		hub.putToAliveHub(x.registration)
		hub.delFromDeadHub(x.registration)
	}
}

func (x *checkT) runCheck() {
	checkConfig := x.registration.GetCheckConfig()
	ticker := time.NewTicker(checkConfig.GetInterval().AsDuration())
	switch checkConfig.GetType() {
	case models.PBServiceType_GRPC:
		// chack instance first
		err := checkGrpc(checkConfig)
		x.update(err)
		for {
			select {
			case <-x.ctx.Done():
				ticker.Stop()
				return
			case <-ticker.C:
				err := checkGrpc(checkConfig)
				x.update(err)
			}
		}
	case models.PBServiceType_HTTP:
		err := checkHttp(checkConfig)
		x.update(err)
		for {
			select {
			case <-x.ctx.Done():
				ticker.Stop()
				return
			case <-ticker.C:
				err := checkHttp(checkConfig)
				x.update(err)
			}
		}
	}
}

func checkGrpc(checkConfig *models.PBServiceRegistration_PBCheckConfig) (err error) {
	conn, err := grpc.NewClient(checkConfig.GetAddr(), grpc.WithTransportCredentials(insecure.NewCredentials()))
	if err != nil {
		return fmt.Errorf("grpc.NewClient failed")
	}
	defer func(conn *grpc.ClientConn) {
		if conn == nil {
			return
		}
		err := conn.Close()
		if err != nil {
			msg := "failed to close grpc connection"
			slog.Error(msg, "err", err)
		}
	}(conn)
	healthClient := grpc_health_v1.NewHealthClient(conn)

	ctx, cancel := context.WithTimeout(context.Background(), checkConfig.GetTimeout().AsDuration())
	defer cancel()
	ctx = metadata.AppendToOutgoingContext(ctx, kk_stage.TraceIdKey, kk_id.GenUUID7())
	resp, err := healthClient.Check(ctx, &grpc_health_v1.HealthCheckRequest{})
	if err != nil {
		return fmt.Errorf("failed to checkT grpc health %w", err)
	}
	status := resp.GetStatus()
	if status == grpc_health_v1.HealthCheckResponse_SERVING {
		return nil
	} else {
		return fmt.Errorf("grpc status code is not ok, status:%d", status)
	}
}

func checkHttp(checkConfig *models.PBServiceRegistration_PBCheckConfig) (err error) {
	httpClient := &http.Client{
		Timeout: checkConfig.GetTimeout().AsDuration(),
	}
	defer httpClient.CloseIdleConnections()
	// send http request to addr
	req, err := http.NewRequest(http.MethodGet, checkConfig.GetAddr(), nil)
	if err != nil {
		return fmt.Errorf("failed to new http request %w", err)
	}
	resp, err := httpClient.Do(req)
	if err != nil {
		return fmt.Errorf("failed to checkT http health %w", err)
	}
	if resp.StatusCode == http.StatusOK {
		return nil
	} else {
		return fmt.Errorf("http status code is not ok, code:%d", resp.StatusCode)
	}
}
