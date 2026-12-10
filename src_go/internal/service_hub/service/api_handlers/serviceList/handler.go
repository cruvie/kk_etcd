package serviceList

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/service"
	"github.com/cruvie/kk_etcd/src_go/internal/service_housekeeper"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.ServiceList_Output, error) {
	service := &service_housekeeper.SerService{}
	serviceList, err := service.ServiceList(x.In.GetServiceType(), x.In.GetServiceName())
	output := &api_def.ServiceList_Output{}
	output.SetServiceList(serviceList)
	return output, err
}
