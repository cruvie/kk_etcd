package global_model

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
)

const globalUser = "globalUser"

// SetLoginUser set current login user to gin context
func SetLoginUser(stage *kk_stage.Stage, user *models.PBUser) {
	stage.Set(globalUser, user)
}

// GetLoginUser get current login user from gin context
func GetLoginUser(stage *kk_stage.Stage) *models.PBUser {
	value, exists := stage.Get(globalUser)
	if !exists {
		return &models.PBUser{}
	}
	return value.(*models.PBUser)
}
