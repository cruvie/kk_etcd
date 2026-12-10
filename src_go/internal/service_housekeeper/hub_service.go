package service_housekeeper

import (
	"slices"
	"sort"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"github.com/cruvie/kk_etcd/src_go/internal/utils"
)

type SerService struct{}

var serServiceInstance = &SerService{}

func (x *SerService) RegisterService(registration *models.PBServiceRegistration) error {
	checkConfig := registration.GetCheckConfig()
	switch checkConfig.GetType() {
	case models.PBServiceType_HTTP:
		if checkConfig.GetAddr() == "" {
			checkConfig.SetAddr("http://" + registration.GetServiceAddr() + models.HealthCheckPath)
		}
	case models.PBServiceType_GRPC:
		if checkConfig.GetAddr() == "" {
			checkConfig.SetAddr(registration.GetServiceAddr())
		}
	}
	err := registration.Check()
	if err != nil {
		return err
	}
	return x.registerService([]*models.PBServiceRegistration{registration})
}

func (x *SerService) DeregisterService(stage *kk_stage.Stage, registration *models.PBServiceRegistration) error {
	return x.deRegisterService(stage, registration)
}

func (x *SerService) ServiceList(serviceType models.PBServiceType, serviceName string) (serviceList *models.PBListService, err error) {
	preFix := models.ServiceRegistrationKey + serviceType.String()
	if serviceName != "" {
		preFix += "/" + serviceName
	}

	list, err := x.serviceList(preFix)
	if err != nil {
		return nil, err
	}

	aliveStatuMap := hub.aliveHub.Data() // TODO: this can deadlock.
	deadStatuMap := hub.deadHub.Data()

	getStatus := func(item *models.PBServiceRegistration) models.PBService_ServiceStatus {
		serviceStatus, ok := aliveStatuMap[item.HubKey()]
		switch {
		case ok:
			{
				index := slices.IndexFunc(serviceStatus.Data(), func(c *models.PBServiceRegistration) bool {
					return c.Equal(item)
				})
				if index != -1 {
					return models.PBService_RUNNING
				}
			}
		default:
			{
				serviceStatus, ok = deadStatuMap[item.HubKey()]
				if !ok {
					return models.PBService_UNKNOWN
				} else {
					index := slices.IndexFunc(serviceStatus.Data(), func(c *models.PBServiceRegistration) bool {
						return c.Equal(item)
					})
					if index != -1 {
						return models.PBService_STOP
					}
				}
			}
		}
		return models.PBService_UNKNOWN
	}
	var pBListService models.PBListService
	for _, item := range list {
		service := &models.PBService{}
		service.SetServiceRegistration(item)
		service.SetStatus(getStatus(item))
		pBListService.SetListService(append(pBListService.GetListService(), service))
	}

	sort.Slice(pBListService.GetListService(), func(i, j int) bool {
		return pBListService.GetListService()[i].GetServiceRegistration().UniqueKey() < pBListService.GetListService()[j].GetServiceRegistration().UniqueKey()
	})
	return &pBListService, nil
}

func (x *SerService) GetServiceAddr(connType models.PBServiceType, serviceName string) (string, error) {
	service, err := getOneAliveService(connType, serviceName)
	if err != nil {
		return "", err
	}
	if service != nil {
		return service.GetServiceAddr(), nil
	}
	return "", utils.ErrNoAvailableConn
}
