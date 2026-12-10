package snapshotRestore

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/backup"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.SnapshotRestore_Output, error) {
	cmdStr, err := x.Service(stage)
	if err != nil {
		return nil, err
	}
	output := &api_def.SnapshotRestore_Output{}
	output.SetCmdStr(cmdStr)
	return output, err
}
