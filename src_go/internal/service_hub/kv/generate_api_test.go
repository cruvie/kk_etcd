//go:build generate

package kv

import (
	"testing"

	"gitee.com/cruvie/kk_kit/go/kk_grpc/grpc_api_gen"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/kv"
	"github.com/cruvie/kk_etcd/src_go/internal/utils"
)

func TestGenImpl(t *testing.T) {
	grpc_api_gen.GenerateImpl(grpc_api_gen.GenerateImplInput{
		ServerName:      "KV",
		Methods:         api_def.KV_ServiceDesc.Methods,
		ApiDefPkgPath:   "github.com/cruvie/kk_etcd/src_go/gen/services/kv",
		HandlersPkgPath: "github.com/cruvie/kk_etcd/src_go/internal/service_hub/kv/api_handlers",
	})
	utils.GenerateImpl(utils.GenerateImplInput{
		ServerName:      "KV",
		Methods:         api_def.KV_ServiceDesc.Methods,
		ApiDefPkgPath:   "github.com/cruvie/kk_etcd/src_go/gen/services/kv",
		HandlersPkgPath: "github.com/cruvie/kk_etcd/src_go/internal/service_hub/kv/api_handlers",
	})
}
