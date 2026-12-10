package kVPut

import (
	"github.com/cruvie/kk_etcd/src_go/internal/utils/apictl"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/kv"
)

type Api struct {
	*apictl.DefaultApi[api_def.KVPut_Input]
}

func NewApi() *Api {
	return &Api{
		DefaultApi: apictl.NewDefaultApi[api_def.KVPut_Input](),
	}
}
