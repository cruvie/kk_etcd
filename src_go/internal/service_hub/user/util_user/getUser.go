package util_user

import (
	"context"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
)

func GetUser(stage *kk_stage.Stage, userName string) (pbUser *models.PBUser, err error) {
	resp, err := global_model.GetClient(stage).
		UserGet(context.Background(), userName)
	if err != nil {
		return nil, err
	}
	pbUser = &models.PBUser{}
	pbUser.SetUserName(userName)
	pbUser.SetPassword("")
	pbUser.SetRoles(resp.Roles)
	return pbUser, err
}
