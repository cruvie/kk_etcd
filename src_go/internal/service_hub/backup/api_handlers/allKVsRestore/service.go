package allKVsRestore

import (
	"encoding/json"
	"log/slog"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/kv/util_kv"
	"google.golang.org/protobuf/encoding/protojson"
)

type backupKV struct {
	Key   string `json:"Key"`
	Value string `json:"Value"`
}

type backupFile struct {
	ListKV []backupKV `json:"ListKV"`
}

// SnapshotRestore todo migrate to etcd cluster manager
func (x *Api) Service(stage *kk_stage.Stage) (err error) {
	span := stage.StartTrace("service")
	defer span.End()

	list := backupFile{}
	err = json.Unmarshal(x.In.GetFile(), &list)
	if err != nil {
		slog.Error("failed to Unmarshal kv", "err", err)
		return err
	}
	if len(list.ListKV) == 0 {
		pbList := &models.PBListKV{}
		if err := protojson.Unmarshal(x.In.GetFile(), pbList); err != nil {
			return err
		}
		for _, pbkv := range pbList.GetListKv() {
			if err := util_kv.PutKV(stage, pbkv.GetKey(), pbkv.GetValue()); err != nil {
				return err
			}
		}
		return nil
	}
	for _, kv := range list.ListKV {
		err := util_kv.PutKV(stage, kv.Key, kv.Value)
		if err != nil {
			return err
		}
	}
	return nil
}
