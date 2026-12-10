package login

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/user"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.Login_Output, error) {
	tokenString, err := x.Service(stage)
	output := &api_def.Login_Output{}
	output.SetToken(tokenString)
	return output, err
}
