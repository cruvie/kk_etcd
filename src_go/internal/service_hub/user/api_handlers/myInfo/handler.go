package myInfo

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/user"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.MyInfo_Output, error) {
	loginUser := global_model.GetLoginUser(stage)
	output := &api_def.MyInfo_Output{}
	output.SetUserName(loginUser.GetUserName())
	output.SetRoles(loginUser.GetRoles())
	return output, nil
}
