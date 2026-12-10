package internal_client

import (
	"context"
	"log/slog"
	"time"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	"github.com/cruvie/kk_etcd/src_go/internal/config"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/role/util_role"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/user/util_user"
	"github.com/cruvie/kk_etcd/src_go/internal/utils"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/consts"

	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"go.etcd.io/etcd/api/v3/v3rpc/rpctypes"
	clientv3 "go.etcd.io/etcd/client/v3"
)

type serToolEtcd struct{}

var toolEtcd serToolEtcd

func (x *serToolEtcd) checkAuthEnabled() (enabled bool) {
	c := clientv3.Config{
		Endpoints:   config.Config.Etcd.Endpoints,
		DialTimeout: 5 * time.Second,
	}
	var err error
	client, err := clientv3.New(c)
	if err != nil {
		panic(err)
	}
	defer func(client *clientv3.Client) {
		err := client.Close()
		if err != nil {
			slog.Error("close etcd client failed", "err", err)
		}
	}(client)
	resp, err := client.AuthStatus(context.Background())
	if err != nil {
		if utils.ErrorIs(err, rpctypes.ErrGRPCUserEmpty) {
			// means auth enabled
			return true
		}
		panic(err)
	}
	return resp.Enabled
}

func (x *serToolEtcd) initRootRolePermission(stage *kk_stage.Stage) {
	// https://etcd.io/docs/v3.5/op-guide/authentication/rbac/
	user := &models.PBUser{}
	user.SetUserName(consts.UserRoot)
	user.SetPassword(config.Config.RootPassword)
	user.SetRoles([]string{consts.RoleRoot})
	// add root user
	err := util_user.AddUser(stage, user)
	if err != nil {
		slog.Error("add root user failed", "err", err)
		panic(err)
	}

	// add root role
	err = util_role.AddRole(stage, consts.RoleRoot)
	if err != nil {
		slog.Error("add etcd role failed", "err", err)
		panic(err)
	}

	//grant all permissions to root role
	//https://etcd.io/docs/v3.5/learning/api/
	//err = serRole.RoleGrantPermission(&models.RoleGrantPermissionParam{
	//	Name: kk_etcd_const.RoleRoot,
	//	Perm: &models.PBPermission{
	//		Key:            `/`,
	//		RangeEnd:       `\0`,
	//		PermissionType: int32(clientv3.PermReadWrite),
	//	},
	//})
	//if err != nil {
	//	slog.Error("grant all permissions to root role failed", "err", err)
	//	panic(err)
	//}

	// grant root role to root user
	err = util_user.UserGrantRole(stage, user)
	if err != nil {
		slog.Error("grant root role to root user failed", "err", err)
		panic(err)
	}
}
