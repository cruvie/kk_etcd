package getUser

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/user"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/user/util_user"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.GetUser_Output, error) {
	user, err := util_user.GetUser(stage, x.In.GetUserName())
	if err != nil {
		return nil, err
	}
	output := &api_def.GetUser_Output{}
	output.SetUser(user)
	return output, err
}
