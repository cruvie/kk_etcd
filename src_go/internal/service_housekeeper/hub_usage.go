package service_housekeeper

import (
	"log/slog"
	"sync"
	"time"

	"gitee.com/cruvie/kk_kit/go/kk_sync"
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"github.com/cruvie/kk_etcd/src_go/internal/service_hub/kv/util_kv"
	"github.com/cruvie/kk_etcd/src_go/internal/utils"
	clientv3 "go.etcd.io/etcd/client/v3"
)

var hub *serverHub

// TODO: deleting a service while its health check is running can race with re-registration.
var hubLock sync.RWMutex //nolint

type serverHub struct {
	aliveHub *hubT
	deadHub  *hubT
}

func InitServiceHub() {
	hub = &serverHub{
		aliveHub: newHubT(),
		deadHub:  newHubT(),
	}
	go hub.watch()
	time.Sleep(1 * time.Second)

	list, err := serServiceInstance.serviceList(models.ServiceRegistrationKey)
	if err != nil {
		panic(err)
	}
	for _, registration := range list {
		hub.putToDeadHub(registration)
	}
}

func (x *serverHub) delFromDeadHub(item *models.PBServiceRegistration) {
	delFromHub(x.deadHub, item)
}

func (x *serverHub) putToDeadHub(item *models.PBServiceRegistration) {
	alreadyExists := putToHub(x.deadHub, item)
	if !alreadyExists {
		startNewCheck(item)
	}
}

func (x *serverHub) delFromAliveHub(item *models.PBServiceRegistration) {
	delFromHub(x.aliveHub, item)
	putAliveHubToEtcd(x.aliveHub)
}

func (x *serverHub) putToAliveHub(item *models.PBServiceRegistration) {
	alreadyExists := putToHub(x.aliveHub, item)
	if !alreadyExists {
		// after put into aliveHub, put all alive conn to etcd for App outside to get conn
		putAliveHubToEtcd(x.aliveHub)
	}
}

// need this for SDK use, which cannot access memory data of running kk_etcd
func (x *serverHub) watch() {
	watchGrpcCh := kc.Watch(kc.Ctx(), models.ServiceRegistrationKey, clientv3.WithPrefix())
	for {
		select {
		case <-kc.Ctx().Done():
			return
		case watchResp := <-watchGrpcCh:
			for _, event := range watchResp.Events {
				switch event.Type {
				case clientv3.EventTypePut:
					item := new(models.PBServiceRegistration)
					err := item.UnMarshal(event.Kv.Value)
					if err != nil {
						slog.Error("watch EventTypePut", "err", err)
						continue
					}
					// new registration putToDeadHub first
					x.putToDeadHub(item)
				case clientv3.EventTypeDelete:
					// paser HubKey from UniqueKey(event.Kv.Key)
					item := new(models.PBServiceRegistration)
					err := item.BuildFromUniqueKey(string(event.Kv.Key))
					if err != nil {
						slog.Error("watch EventTypeDelete BuildFromUniqueKey", "err", err)
						continue
					}
					x.delFromDeadHub(item)
					x.delFromAliveHub(item)
					stopCheck(item.UniqueKey())
				}
			}
		}
	}
}

func getOneAliveService(connType models.PBServiceType, serviceName string) (*models.PBServiceRegistration, error) {
	aliveHub, err := getAliveHubFromEtcd()
	if err != nil {
		return nil, err
	}
	addresses, ok := aliveHub.Get(connType.HubKey(serviceName))
	if !ok {
		return nil, utils.ErrNoAvailableConn
	}
	shuffle := addresses.Shuffle()
	for _, item := range shuffle {
		checkConfig := item.GetCheckConfig()
		switch checkConfig.GetType() {
		case models.PBServiceType_GRPC:
			err := checkGrpc(checkConfig)
			if err != nil {
				continue
			}
			return item, nil
		case models.PBServiceType_HTTP:
			err := checkHttp(checkConfig)
			if err != nil {
				continue
			}
			return item, nil
		default:
			continue
		}
	}
	return nil, utils.ErrNoAvailableConn
}

func putAliveHubToEtcd(hub *hubT) {
	err := util_kv.PutExistUpdateJson(kc.Client, models.ServiceAliveKey, hub)
	if err != nil {
		slog.Error("failed to put to etcd", "err", err)
		return
	}
}

func getAliveHubFromEtcd() (*hubT, error) {
	newHub := newHubT()
	err := util_kv.GetJson(kc.Client, models.ServiceAliveKey, newHub)
	if err != nil {
		slog.Error("failed to get from etcd", "err", err)
		return nil, err
	}
	return newHub, nil
}

func delFromHub(hub *hubT, item *models.PBServiceRegistration) {
	conns, ok := hub.Get(item.HubKey())
	if ok {
		conns.DeleteFunc(func(c *models.PBServiceRegistration) bool {
			return c.UniqueKey() == item.UniqueKey()
		})
	}
}

func putToHub(hub *hubT, item *models.PBServiceRegistration) (alreadyExists bool) {
	conns, ok := hub.Get(item.HubKey())
	if ok {
		firstIndex := conns.FirstIndexFunc(func(c *models.PBServiceRegistration) bool {
			return c.Equal(item)
		})
		if firstIndex != -1 {
			return true
		} else {
			// replace if exists, append if not
			conns.ReplaceAllOrAppend(item, func(r *models.PBServiceRegistration) bool {
				// check key only
				return r.HubKey() == item.HubKey()
			})
		}
	} else {
		newConns := kk_sync.NewSlice[*models.PBServiceRegistration]()
		newConns.Append(item)
		hub.Set(item.HubKey(), newConns)
	}
	return false
}
