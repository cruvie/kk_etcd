package logout

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/user"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.Logout_Output, error) {
	err := x.Service(stage)
	return &api_def.Logout_Output{}, err
}
