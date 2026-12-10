package roleDelete

import (
	"errors"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/role"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/consts"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.RoleDelete_Output, error) {
	if x.In.GetName() == consts.RoleRoot {
		return nil, errors.New("illegal delete root role")
	}
	err := x.Service(stage)
	return &api_def.RoleDelete_Output{}, err
}
