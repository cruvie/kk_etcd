package kVList

import (
	"slices"
	"strings"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/kv"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.KVList_Output, error) {
	list, err := x.Service(stage)
	if err != nil {
		return nil, err
	}
	list.SetListKv(slices.DeleteFunc(list.GetListKv(), func(kv *models.PBKV) bool {
		return strings.HasPrefix(kv.GetKey(), models.ServiceKey)
	}))
	output := &api_def.KVList_Output{}
	output.SetKvList(list)
	return output, err
}
