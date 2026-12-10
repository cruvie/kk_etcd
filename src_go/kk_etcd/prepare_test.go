//go:build integration

package kk_etcd_test

import (
	"log"
	"os"
	"time"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/service"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/consts"
	"github.com/cruvie/kk_etcd/src_go/kk_etcd"
	clientv3 "go.etcd.io/etcd/client/v3"
	"google.golang.org/grpc"
	"google.golang.org/grpc/credentials/insecure"
)

var testServiceClient api_def.ServiceClient

func initGrpcClient() {
	serverAddress := "localhost:8081"
	conn, err := grpc.NewClient(serverAddress, grpc.WithTransportCredentials(insecure.NewCredentials()))
	if err != nil {
		log.Fatalf("failed to connect: %v", err)
	}
	defer conn.Close() //nolint

	testServiceClient = api_def.NewServiceClient(conn)
}

func initTestEnv() kk_etcd.CloseFunc {
	endpoint := os.Getenv("KK_ETCD_TEST_ENDPOINT")
	if endpoint == "" {
		endpoint = "http://127.0.0.1:2379"
	}
	username := os.Getenv("KK_ETCD_TEST_USERNAME")
	if username == "" {
		username = "root"
	}
	password := os.Getenv("KK_ETCD_TEST_PASSWORD")
	if password == "" {
		password = "root"
	}

	configLog := kk_stage.ConfigLog{
		DebugMode:  true,
		Lumberjack: kk_stage.DefaultLogConfig(time.Now(), consts.ServiceName),
		StartTime:  time.Now(),
	}
	configLog.Init()
	defer configLog.Close()
	closeFunc, err := kk_etcd.InitClient(&kk_etcd.InitClientConfig{
		Config: clientv3.Config{
			Endpoints: []string{endpoint},
			Username:  username,
			Password:  password,
		},
		DebugMode: true,
	})
	if err != nil {
		panic(err)
	}
	return closeFunc
}
