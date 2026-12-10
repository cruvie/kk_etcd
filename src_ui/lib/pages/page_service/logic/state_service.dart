import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:kk_etcd/gen/services/service/DeregisterService.pb.dart';
import 'package:kk_etcd/gen/services/service/ServiceList.pb.dart';
import 'package:kk_etcd/gen/models/pb_service_kk_etcd.pb.dart';
import 'package:kk_etcd/gen/models/pb_service_registration.pb.dart';
import 'package:kk_etcd/page_routes/router_util.dart';
import 'package:kk_etcd/utils/connect/client.dart';

import 'package:kk_kit/kk_util/log.dart';
import 'package:kk_kit/kk_widget/kk_snack_bar.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'state_service.g.dart';

class StateService {
  PBListService pbListServiceHttp = PBListService();
  PBListService pbListServiceGrpc = PBListService();
}

@riverpod
class Service extends _$Service {
  @override
  StateService build() {
    return StateService();
  }

  Future<bool> serviceList(ServiceList_Input param) async {
    bool finished = false;
    try {
      ServiceList_Output resp = await serviceClientStub.serviceList(param);
      
      switch (param.serviceType) {
        case PBServiceType.HTTP:
          {
            state.pbListServiceHttp.clear();
            state.pbListServiceHttp.listService.addAll(
              resp.serviceList.listService,
            );
          }
        case PBServiceType.GRPC:
          {
            state.pbListServiceGrpc.clear();
            state.pbListServiceGrpc.listService.addAll(
              resp.serviceList.listService,
            );
          }
        case PBServiceType.UNKNOWN:
        // TODO: Handle this case.
          break;
      }

      ref.notifyListeners();
      finished = true;
    } catch (e) {
      log.info("serviceList $e");
      KKSnackBar.error(
        getGlobalCtx(),
        const Text('failed to get service list!'),
      );
      finished = false;
    }
    return finished;
  }

  Future<bool> deregisterService(DeregisterService_Input param) async {
    bool finished = false;
    try {
      await serviceClientStub.deregisterService(param);
      
      switch (param.service.serviceRegistration.serviceType) {
        case PBServiceType.HTTP:
          {
            state.pbListServiceHttp.listService.removeWhere((e) {
              return (e.serviceRegistration.serviceName ==
                  param.service.serviceRegistration.serviceName) &&
                  (e.serviceRegistration.serviceAddr ==
                      param.service.serviceRegistration.serviceAddr);
            });
          }
        case PBServiceType.GRPC:
          {
            state.pbListServiceGrpc.listService.removeWhere((e) {
              return (e.serviceRegistration.serviceName ==
                  param.service.serviceRegistration.serviceName) &&
                  (e.serviceRegistration.serviceAddr ==
                      param.service.serviceRegistration.serviceAddr);
            });
          }
        case PBServiceType.UNKNOWN:
        // TODO: Handle this case.
          break;
      }

      ref.notifyListeners();
      KKSnackBar.ok(getGlobalCtx(), const Text("deregister success"));
      finished = true;
    } catch (e) {
      log.info("deregisterService $e");
      finished = false;
    }
    return finished;
  }
}
