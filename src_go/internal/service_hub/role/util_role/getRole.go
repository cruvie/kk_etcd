package util_role

import (
	"context"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
)

func GetRole(stage *kk_stage.Stage, roleName string) (role *models.PBRole, err error) {
	r, err := global_model.GetClient(stage).RoleGet(context.Background(), roleName)
	if err != nil {
		return nil, err
	}
	role = &models.PBRole{}
	role.SetName(roleName)
	perms := make([]*models.PBPermission, 0, len(r.Perm))
	for _, permission := range r.Perm {
		perm := &models.PBPermission{}
		perm.SetKey(string(permission.Key))
		perm.SetRangeEnd(string(permission.RangeEnd))
		perm.SetPermissionType(int32(permission.PermType))
		perms = append(perms, perm)
	}
	role.SetPerms(perms)
	return role, nil
}
