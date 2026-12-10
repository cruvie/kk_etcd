package roleRevokePermission

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/role"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.RoleRevokePermission_Output, error) {
	err := x.Service(stage)
	if err != nil {
		return nil, err
	}
	return &api_def.RoleRevokePermission_Output{}, nil
}
