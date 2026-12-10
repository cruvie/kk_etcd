package kVGet

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/kv"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.KVGet_Output, error) {
	value, err := x.Service(stage)
	kv := &models.PBKV{}
	kv.SetKey(x.In.GetKey())
	kv.SetValue(string(value))
	output := &api_def.KVGet_Output{}
	output.SetKv(kv)
	return output, err
}
