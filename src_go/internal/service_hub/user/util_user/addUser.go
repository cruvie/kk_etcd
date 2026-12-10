package util_user

import (
	"context"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"github.com/cruvie/kk_etcd/src_go/internal/utils"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
	"go.etcd.io/etcd/api/v3/v3rpc/rpctypes"
)

func AddUser(stage *kk_stage.Stage, user *models.PBUser) error {
	// only need username and password
	_, err := global_model.GetClient(stage).UserAdd(
		context.Background(),
		user.GetUserName(),
		user.GetPassword(),
	)
	if err != nil && !utils.ErrorIs(err, rpctypes.ErrGRPCUserAlreadyExist) {
		return err
	}
	return nil
}
