package kk_etcd

import (
	models "github.com/cruvie/kk_etcd/src_go/gen/models"
	"github.com/cruvie/kk_etcd/src_go/internal/service_housekeeper"
	"google.golang.org/grpc"
)

var serService service_housekeeper.SerService

// RegisterService register service to etcd
func RegisterService(registration *models.PBServiceRegistration) error {
	err := serService.RegisterService(registration)
	return err
}

// GetGrpcClient get grpc client for serviceName
//
// don't forget to close conn conn.Close()
func GetGrpcClient[T any](
	serviceName string,
	clientBuilder func(grpcConn grpc.ClientConnInterface) (client T),
	opts ...grpc.DialOption,
) (conn *grpc.ClientConn, client T, err error) {
	addr, err := serService.GetServiceAddr(models.PBServiceType_GRPC, serviceName)
	if err != nil {
		return nil, client, err
	}

	conn, err = grpc.NewClient(addr,
		opts...,
	)
	client = clientBuilder(conn)
	return conn, client, err
}
