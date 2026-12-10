package service_housekeeper

import (
	"context"
	"log/slog"

	"gitee.com/cruvie/kk_kit/go/kk_stage"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"go.etcd.io/etcd/client/v3/kubernetes"
)

func (*SerService) registerService(registrations []*models.PBServiceRegistration) error {
	for _, registration := range registrations {
		val, err := registration.Marshal()
		if err != nil {
			slog.Error("failed to get Marshal", "err", err, "service", registration)
			return err
		}
		_, err = kc.Put(context.Background(), registration.UniqueKey(), val)
		if err != nil {
			slog.Error("failed to put to etcd", "err", err, "service", registration)
			return err
		}
	}
	return nil
}

func (*SerService) deRegisterService(stage *kk_stage.Stage, registration *models.PBServiceRegistration) error {
	_, err := kc.Delete(context.Background(), registration.UniqueKey())
	if err != nil {
		slog.Error("failed to delete from etcd", "err", err)
		return err
	}
	return nil
}

// serviceList nil serviceType means all serviceType
func (*SerService) serviceList(keyPrefix string) (serviceList []*models.PBServiceRegistration, err error) {
	resp, err := kc.List(context.Background(), keyPrefix, kubernetes.ListOptions{
		Revision: 0,
		Limit:    0,
		Continue: "",
	})
	if err != nil {
		return nil, err
	}
	serviceList = make([]*models.PBServiceRegistration, 0)
	for _, kv := range resp.Kvs {
		if kv.Value != nil {
			registration := &models.PBServiceRegistration{}
			err = registration.UnMarshal(kv.Value)
			if err != nil {
				return nil, err
			}
			serviceList = append(serviceList, registration)
		}
	}
	return serviceList, nil
}
