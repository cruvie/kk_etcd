//
//  Generated code. Do not modify.
//  source: services/service/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "DeregisterService.pb.dart" as servicesserviceDeregisterService;
import "ServiceList.pb.dart" as servicesserviceServiceList;

abstract final class Service {
  /// Fully-qualified name of the Service service.
  static const name = 'kk_etcd.Service';

  static const deregisterService = connect.Spec(
    '/$name/DeregisterService',
    connect.StreamType.unary,
    servicesserviceDeregisterService.DeregisterService_Input.new,
    servicesserviceDeregisterService.DeregisterService_Output.new,
  );

  static const serviceList = connect.Spec(
    '/$name/ServiceList',
    connect.StreamType.unary,
    servicesserviceServiceList.ServiceList_Input.new,
    servicesserviceServiceList.ServiceList_Output.new,
  );
}
