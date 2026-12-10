package util_user

import (
	"slices"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	"github.com/cruvie/kk_etcd/src_go/internal/utils"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/consts"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
)

func CheckRootRole(stage *kk_stage.Stage) error {
	if slices.Contains(global_model.GetLoginUser(stage).GetRoles(), consts.RoleRoot) {
		return nil
	}
	return utils.ErrNoRootRole
}
