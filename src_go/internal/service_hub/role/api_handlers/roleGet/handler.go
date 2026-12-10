package roleGet

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/role"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/role/util_role"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.RoleGet_Output, error) {
	role, err := util_role.GetRole(stage, x.In.GetName())
	output := &api_def.RoleGet_Output{}
	output.SetRole(role)
	return output, err
}
