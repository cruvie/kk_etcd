package snapshot

import (
	"context"
	"io"
	"log/slog"
	"time"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/backup"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
)

func (x *Api) Service(stage *kk_stage.Stage) (*api_def.Snapshot_Output, error) {
	span := stage.StartTrace("service")
	defer span.End()

	// etcdctl --endpoints=127.0.0.1:2379 --user kk_etcd:kk_etcd snapshot save /backup/snapshot.db
	backupData, err := global_model.GetClient(stage).Snapshot(context.Background())
	defer func(backupData io.ReadCloser) {
		if backupData != nil {
			err := backupData.Close()
			if err != nil {
				slog.Error("Failed to close backup data", "err", err)
			}
		}
	}(backupData)
	if err != nil {
		return nil, err
	}

	snapshotBytes, err := io.ReadAll(backupData)
	if err != nil {
		return nil, err
	}
	timeStr := time.Now().Format(time.DateTime)
	fileName := "etcd_" + timeStr + ".snapshot"

	output := &api_def.Snapshot_Output{}
	output.SetName(fileName)
	output.SetFile(snapshotBytes)
	return output, nil
}
