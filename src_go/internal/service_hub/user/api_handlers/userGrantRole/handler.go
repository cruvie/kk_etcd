package userGrantRole

import (
	"errors"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/user"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/consts"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.UserGrantRole_Output, error) {
	if x.In.GetUserName() == consts.UserRoot {
		return nil, errors.New("illegal modify root user's role")
	}
	user := &models.PBUser{}
	user.SetUserName(x.In.GetUserName())
	user.SetRoles(x.In.GetRoles())
	err := x.Service(stage, user)
	return &api_def.UserGrantRole_Output{}, err
}
