package userDelete

import (
	"errors"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/user"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/consts"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.UserDelete_Output, error) {
	if x.In.GetUserName() == consts.UserRoot ||
		x.In.GetUserName() == global_model.GetLoginUser(stage).GetUserName() {
		return nil, errors.New("illegal delete root or current logged in user")
	}
	err := x.Service(stage, x.In.GetUserName())
	return &api_def.UserDelete_Output{}, err
}
