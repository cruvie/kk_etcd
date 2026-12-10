package userList

import (
	"context"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/user/util_user"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
)

func (x *Api) Service(stage *kk_stage.Stage) (users *models.PBListUser, err error) {
	span := stage.StartTrace("service")
	defer span.End()

	list, err := global_model.GetClient(stage).UserList(context.Background())
	if err != nil {
		return nil, err
	}
	users = &models.PBListUser{}
	for _, userName := range list.Users {
		user, err := util_user.GetUser(stage, userName)
		if err != nil {
			return nil, err
		}
		users.SetListUser(append(users.GetListUser(), user))
	}
	return users, nil
}
