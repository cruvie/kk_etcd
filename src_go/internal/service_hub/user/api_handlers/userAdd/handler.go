package userAdd

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/user"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.UserAdd_Output, error) {
	user := &models.PBUser{}
	user.SetUserName(x.In.GetUserName())
	user.SetPassword(x.In.GetPassword())
	user.SetRoles(x.In.GetRoles())
	err := x.Service(stage, user)
	return &api_def.UserAdd_Output{}, err
}
