//go:build generate

package user

import (
	"testing"

	"gitee.com/cruvie/kk_kit/go/kk_grpc/grpc_api_gen"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/user"
	"github.com/cruvie/kk_etcd/src_go/internal/utils"
)

func TestGenImpl(t *testing.T) {
	grpc_api_gen.GenerateImpl(grpc_api_gen.GenerateImplInput{
		ServerName:      "User",
		Methods:         api_def.User_ServiceDesc.Methods,
		ApiDefPkgPath:   "github.com/cruvie/kk_etcd/src_go/gen/services/user",
		HandlersPkgPath: "github.com/cruvie/kk_etcd/src_go/internal/service_hub/user/api_handlers",
	})
	utils.GenerateImpl(utils.GenerateImplInput{
		ServerName:      "User",
		Methods:         api_def.User_ServiceDesc.Methods,
		ApiDefPkgPath:   "github.com/cruvie/kk_etcd/src_go/gen/services/user",
		HandlersPkgPath: "github.com/cruvie/kk_etcd/src_go/internal/service_hub/user/api_handlers",
	})
}
