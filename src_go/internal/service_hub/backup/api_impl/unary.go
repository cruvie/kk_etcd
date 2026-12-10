package api_impl

import (
	"context"

	"connectrpc.com/connect/v2"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/backup"
	"github.com/cruvie/kk_etcd/src_go/gen/services/backup/backupconnect"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/backup/api_handlers/allKVsBackup"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/backup/api_handlers/allKVsRestore"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/backup/api_handlers/snapshot"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/backup/api_handlers/snapshotInfo"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/backup/api_handlers/snapshotRestore"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/apictl"
)

type server struct{}

func RegisterServer(connectServer *connect.Server) {
	backupconnect.RegisterBackupHandler(connectServer, &server{})
}

func (x *server) AllKVsBackup(ctx context.Context, input *api_def.AllKVsBackup_Input) (*api_def.AllKVsBackup_Output, error) {
	return apictl.Handler(ctx, input, allKVsBackup.NewApi)
}

func (x *server) AllKVsRestore(ctx context.Context, input *api_def.AllKVsRestore_Input) (*api_def.AllKVsRestore_Output, error) {
	return apictl.Handler(ctx, input, allKVsRestore.NewApi)
}

func (x *server) Snapshot(ctx context.Context, input *api_def.Snapshot_Input) (*api_def.Snapshot_Output, error) {
	return apictl.Handler(ctx, input, snapshot.NewApi)
}

func (x *server) SnapshotInfo(ctx context.Context, input *api_def.SnapshotInfo_Input) (*api_def.SnapshotInfo_Output, error) {
	return apictl.Handler(ctx, input, snapshotInfo.NewApi)
}

func (x *server) SnapshotRestore(ctx context.Context, input *api_def.SnapshotRestore_Input) (*api_def.SnapshotRestore_Output, error) {
	return apictl.Handler(ctx, input, snapshotRestore.NewApi)
}
