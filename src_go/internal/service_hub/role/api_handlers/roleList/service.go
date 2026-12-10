package roleList

import (
	"context"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/role/util_role"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
)

func (x *Api) Service(stage *kk_stage.Stage) (roles *models.PBListRole, err error) {
	span := stage.StartTrace("service")
	defer span.End()

	list, err := global_model.GetClient(stage).RoleList(context.Background())
	if err != nil {
		return nil, err
	}
	roles = &models.PBListRole{}
	for _, roleName := range list.Roles {
		role, err := util_role.GetRole(stage, roleName)
		if err != nil {
			return nil, err
		}
		roles.SetList(append(roles.GetList(), role))
	}
	return roles, nil
}
