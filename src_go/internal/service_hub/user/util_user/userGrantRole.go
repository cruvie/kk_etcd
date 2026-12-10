package util_user

import (
	"context"
	"errors"

	"gitee.com/cruvie/kk_kit/go/kk_slice"
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
)

func UserGrantRole(stage *kk_stage.Stage, user *models.PBUser) error {
	oldUser, err := GetUser(stage, user.GetUserName())
	if err != nil {
		return err
	}

	del, add := kk_slice.Diff(oldUser.GetRoles(), user.GetRoles())
	for _, role := range del {
		_, err := global_model.GetClient(stage).UserRevokeRole(context.Background(), user.GetUserName(), role)
		if err != nil {
			return errors.Join(err, errors.New("failed to revoke role"))
		}
	}

	for _, role := range add {
		_, err := global_model.GetClient(stage).UserGrantRole(context.Background(), user.GetUserName(), role)
		if err != nil {
			return err
		}
	}

	return nil
}
