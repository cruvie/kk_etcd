package kVList

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/kv/util_kv"
	clientv3 "go.etcd.io/etcd/client/v3"
)

func (x *Api) Service(stage *kk_stage.Stage) (list *models.PBListKV, err error) {
	span := stage.StartTrace("service")
	defer span.End()

	return util_kv.ListKV(stage, x.In.GetPrefix(), clientv3.WithPrefix())
}
