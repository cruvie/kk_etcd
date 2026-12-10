//
//  Generated code. Do not modify.
//  source: services/service/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "DeregisterService.pb.dart" as servicesserviceDeregisterService;
import "service.connect.spec.dart" as specs;
import "ServiceList.pb.dart" as servicesserviceServiceList;

extension type ServiceClient (connect.Transport _transport) {
  Future<servicesserviceDeregisterService.DeregisterService_Output> deregisterService(
    servicesserviceDeregisterService.DeregisterService_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Service.deregisterService,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesserviceServiceList.ServiceList_Output> serviceList(
    servicesserviceServiceList.ServiceList_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Service.serviceList,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
