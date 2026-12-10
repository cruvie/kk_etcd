package userList

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/user"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.UserList_Output, error) {
	users, err := x.Service(stage)
	if err != nil {
		return nil, err
	}
	output := &api_def.UserList_Output{}
	output.SetListUser(users)
	return output, err
}
