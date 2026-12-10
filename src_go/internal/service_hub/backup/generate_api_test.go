//go:build generate

package backup

import (
	"testing"

	"gitee.com/cruvie/kk_kit/go/kk_grpc/grpc_api_gen"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/backup"
	"github.com/cruvie/kk_etcd/src_go/internal/utils"
)

func TestGenImpl(t *testing.T) {
	grpc_api_gen.GenerateImpl(grpc_api_gen.GenerateImplInput{
		ServerName:      "Backup",
		Methods:         api_def.Backup_ServiceDesc.Methods,
		ApiDefPkgPath:   "github.com/cruvie/kk_etcd/src_go/gen/services/backup",
		HandlersPkgPath: "github.com/cruvie/kk_etcd/src_go/internal/service_hub/backup/api_handlers",
	})
	utils.GenerateImpl(utils.GenerateImplInput{
		ServerName:      "Backup",
		Methods:         api_def.Backup_ServiceDesc.Methods,
		ApiDefPkgPath:   "github.com/cruvie/kk_etcd/src_go/gen/services/backup",
		HandlersPkgPath: "github.com/cruvie/kk_etcd/src_go/internal/service_hub/backup/api_handlers",
	})
}
