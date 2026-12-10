package allKVsBackup

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/backup"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.AllKVsBackup_Output, error) {
	response, err := x.Service(stage)
	if err != nil {
		return nil, err
	}
	return response, err
}
