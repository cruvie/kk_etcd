package snapshotInfo

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/backup"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.SnapshotInfo_Output, error) {
	info, err := x.Service(stage)
	if err != nil {
		return nil, err
	}
	output := &api_def.SnapshotInfo_Output{}
	output.SetInfo(info)
	return output, err
}
