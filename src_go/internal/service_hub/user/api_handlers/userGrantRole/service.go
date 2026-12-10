package userGrantRole

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/user/util_user"
)

func (x *Api) Service(stage *kk_stage.Stage, user *models.PBUser) error {
	span := stage.StartTrace("service")
	defer span.End()

	return util_user.UserGrantRole(stage, user)
}
