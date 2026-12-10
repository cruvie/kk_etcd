package serviceList

import (
	"errors"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
)

func (x *Api) CheckInput(stage *kk_stage.Stage) error {
	if x.In.GetServiceType() == models.PBServiceType_UNKNOWN {
		return errors.New("ServiceType is Unknow")
	}

	return nil
}
