package api_impl

import (
	"context"

	"connectrpc.com/connect/v2"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/role"
	"github.com/cruvie/kk_etcd/src_go/gen/services/role/roleconnect"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/role/api_handlers/roleAdd"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/role/api_handlers/roleDelete"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/role/api_handlers/roleGet"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/role/api_handlers/roleGrantPermission"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/role/api_handlers/roleList"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/role/api_handlers/roleRevokePermission"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/apictl"
)

type server struct{}

func RegisterServer(connectServer *connect.Server) {
	roleconnect.RegisterRoleHandler(connectServer, &server{})
}

func (x *server) RoleAdd(ctx context.Context, input *api_def.RoleAdd_Input) (*api_def.RoleAdd_Output, error) {
	return apictl.Handler(ctx, input, roleAdd.NewApi)
}

func (x *server) RoleDelete(ctx context.Context, input *api_def.RoleDelete_Input) (*api_def.RoleDelete_Output, error) {
	return apictl.Handler(ctx, input, roleDelete.NewApi)
}

func (x *server) RoleGet(ctx context.Context, input *api_def.RoleGet_Input) (*api_def.RoleGet_Output, error) {
	return apictl.Handler(ctx, input, roleGet.NewApi)
}

func (x *server) RoleGrantPermission(ctx context.Context, input *api_def.RoleGrantPermission_Input) (*api_def.RoleGrantPermission_Output, error) {
	return apictl.Handler(ctx, input, roleGrantPermission.NewApi)
}

func (x *server) RoleList(ctx context.Context, input *api_def.RoleList_Input) (*api_def.RoleList_Output, error) {
	return apictl.Handler(ctx, input, roleList.NewApi)
}

func (x *server) RoleRevokePermission(ctx context.Context, input *api_def.RoleRevokePermission_Input) (*api_def.RoleRevokePermission_Output, error) {
	return apictl.Handler(ctx, input, roleRevokePermission.NewApi)
}
