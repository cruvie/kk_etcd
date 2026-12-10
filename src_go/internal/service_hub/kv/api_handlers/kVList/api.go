package kVList

import (
	"github.com/cruvie/kk_etcd/src_go/internal/utils/apictl"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/kv"
)

type Api struct {
	*apictl.DefaultApi[api_def.KVList_Input]
}

func NewApi() *Api {
	return &Api{
		DefaultApi: apictl.NewDefaultApi[api_def.KVList_Input](),
	}
}
