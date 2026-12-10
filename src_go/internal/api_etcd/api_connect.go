package api_etcd

import (
	"errors"
	"fmt"
	"log/slog"
	"net"
	"net/http"

	"connectrpc.com/connect/v2"
	"connectrpc.com/connect/v2/connecthttp"
	"gitee.com/cruvie/kk_kit/go/kk_server"
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	"github.com/cruvie/kk_etcd/src_go/internal/config"
	apiImplBackup "github.com/cruvie/kk_etcd/src_go/internal/service_hub/backup/api_impl"
	apiImplKv "github.com/cruvie/kk_etcd/src_go/internal/service_hub/kv/api_impl"
	apiImplRole "github.com/cruvie/kk_etcd/src_go/internal/service_hub/role/api_impl"
	apiImplService "github.com/cruvie/kk_etcd/src_go/internal/service_hub/service/api_impl"
	apiImplUser "github.com/cruvie/kk_etcd/src_go/internal/service_hub/user/api_impl"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/middleware"
)

func NewConnectServer(stage *kk_stage.Stage) *kk_server.KKRunServer {
	listener, err := net.Listen("tcp", fmt.Sprintf(":%d", config.Config.Port))
	if err != nil {
		panic(err)
	}

	connectServer := connect.NewServer(
		middleware.ConnectRecovery(),
		middleware.ConnectStage(),
		middleware.ConnectEtcdClient(),
	)
	apiImplRole.RegisterServer(connectServer)
	apiImplUser.RegisterServer(connectServer)
	apiImplService.RegisterServer(connectServer)
	apiImplKv.RegisterServer(connectServer)
	apiImplBackup.RegisterServer(connectServer)

	mux := http.NewServeMux()
	connecthttp.Mount(mux, connectServer)
	mux.HandleFunc("/health", func(w http.ResponseWriter, _ *http.Request) {
		w.WriteHeader(http.StatusOK)
		_, _ = w.Write([]byte("ok"))
	})

	httpServer := &http.Server{Handler: withCORS(mux)}
	run := func() {
		if err := httpServer.Serve(listener); err != nil && !errors.Is(err, http.ErrServerClosed) {
			panic(err)
		}
	}
	done := func(quitCh <-chan struct{}) {
		<-quitCh
		if err := httpServer.Shutdown(stage.Ctx); err != nil {
			slog.Error("connect server shutdown failed", "err", err)
		}
	}
	return &kk_server.KKRunServer{Run: run, Done: done}
}

func withCORS(next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Access-Control-Allow-Origin", "*")
		w.Header().Set("Access-Control-Allow-Methods", "GET, POST, OPTIONS")
		w.Header().Set("Access-Control-Allow-Headers", "Content-Type, Authorization, Connect-Protocol-Version, Connect-Timeout-Ms, Grpc-Timeout, UserName, Password, TraceId")
		w.Header().Set("Access-Control-Expose-Headers", "Connect-Protocol-Version, Grpc-Status, Grpc-Message")
		if r.Method == http.MethodOptions {
			w.WriteHeader(http.StatusNoContent)
			return
		}
		next.ServeHTTP(w, r)
	})
}
