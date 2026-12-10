package deregisterService

import (
	"gitee.com/cruvie/kk_kit/go/kk_stage"
	api_def "github.com/cruvie/kk_etcd/src_go/gen/services/service"
	"github.com/cruvie/kk_etcd/src_go/internal/service_housekeeper"
)

func (x *Api) Handler(stage *kk_stage.Stage) (*api_def.DeregisterService_Output, error) {
	server := &service_housekeeper.SerService{}
	err := server.DeregisterService(stage,
		x.In.GetService().GetServiceRegistration())
	if err != nil {
		return nil, err
	}
	return &api_def.DeregisterService_Output{}, nil
}
