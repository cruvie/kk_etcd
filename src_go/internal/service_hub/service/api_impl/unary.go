package api_impl

import (
	"context"

	"connectrpc.com/connect/v2"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/service"
	"github.com/cruvie/kk_etcd/src_go/gen/services/service/serviceconnect"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/service/api_handlers/deregisterService"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/service/api_handlers/serviceList"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/apictl"
)

type server struct{}

func RegisterServer(connectServer *connect.Server) {
	serviceconnect.RegisterServiceHandler(connectServer, &server{})
}

func (x *server) DeregisterService(ctx context.Context, input *api_def.DeregisterService_Input) (*api_def.DeregisterService_Output, error) {
	return apictl.Handler(ctx, input, deregisterService.NewApi)
}

func (x *server) ServiceList(ctx context.Context, input *api_def.ServiceList_Input) (*api_def.ServiceList_Output, error) {
	return apictl.Handler(ctx, input, serviceList.NewApi)
}
