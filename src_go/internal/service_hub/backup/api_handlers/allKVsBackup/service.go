package allKVsBackup

import (
	"context"
	"encoding/json"
	"strings"
	"time"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/backup"
	"github.com/cruvie/kk_etcd/src_go/internal/utils/global_model"
	clientv3 "go.etcd.io/etcd/client/v3"
)

type backupKV struct {
	Key   string `json:"Key"`
	Value string `json:"Value"`
}

type backupFile struct {
	ListKV []backupKV `json:"ListKV"`
}

func (x *Api) Service(stage *kk_stage.Stage) (*api_def.AllKVsBackup_Output, error) {
	span := stage.StartTrace("service")
	defer span.End()

	list := backupFile{}
	getOutput, err := global_model.GetClient(stage).Get(context.Background(), "", clientv3.WithPrefix())
	if err != nil {
		return nil, err
	}
	for _, kv := range getOutput.Kvs {
		// todo only support backup normal kv
		if strings.HasPrefix(string(kv.Key), models.PBServiceType_HTTP.String()) ||
			strings.HasPrefix(string(kv.Key), models.PBServiceType_GRPC.String()) {
			continue
		}

		list.ListKV = append(list.ListKV, backupKV{
			Key:   string(kv.Key),
			Value: string(kv.Value),
		})
	}
	marshal, err := json.Marshal(list)
	if err != nil {
		return nil, err
	}
	timeStr := time.Now().Format(time.DateTime)
	fileName := "etcd_all_kv_" + timeStr + ".json"
	output := &api_def.AllKVsBackup_Output{}
	output.SetName(fileName)
	output.SetFile(marshal)
	return output, nil
}
