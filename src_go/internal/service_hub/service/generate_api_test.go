//go:build generate

package service

import (
	"testing"

	"gitee.com/cruvie/kk_kit/go/kk_grpc/grpc_api_gen"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/service"
	"github.com/cruvie/kk_etcd/src_go/internal/utils"
)

func TestGenImpl(t *testing.T) {
	grpc_api_gen.GenerateImpl(grpc_api_gen.GenerateImplInput{
		ServerName:      "Service",
		Methods:         api_def.Service_ServiceDesc.Methods,
		ApiDefPkgPath:   "github.com/cruvie/kk_etcd/src_go/gen/services/service",
		HandlersPkgPath: "github.com/cruvie/kk_etcd/src_go/internal/service_hub/service/api_handlers",
	})
	utils.GenerateImpl(utils.GenerateImplInput{
		ServerName:      "Service",
		Methods:         api_def.Service_ServiceDesc.Methods,
		ApiDefPkgPath:   "github.com/cruvie/kk_etcd/src_go/gen/services/service",
		HandlersPkgPath: "github.com/cruvie/kk_etcd/src_go/internal/service_hub/service/api_handlers",
	})
}
