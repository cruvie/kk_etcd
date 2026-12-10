import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kk_etcd/gen/services/service/DeregisterService.pb.dart';
import 'package:kk_etcd/gen/services/service/ServiceList.pb.dart';
import 'package:kk_etcd/gen/models/pb_service_kk_etcd.pb.dart';
import 'package:kk_etcd/gen/models/pb_service_registration.pb.dart';
import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/pages/page_service/logic/state_service.dart';
import 'package:kk_etcd/ui/app_components.dart';
import 'package:kk_etcd/ui/app_theme.dart';

class PageServiceBase extends ConsumerStatefulWidget {
  const PageServiceBase(this.serviceType, this.pbListService, {super.key});

  final PBServiceType serviceType;
  final PBListService pbListService;

  @override
  ConsumerState createState() => _PageServiceBaseState();
}

class _PageServiceBaseState extends ConsumerState<PageServiceBase> {
  @override
  void initState() {
    super.initState();
    initData();
  }

  Future<void> initData() async {
    await ref
        .read(serviceProvider.notifier)
        .serviceList(ServiceList_Input(serviceType: widget.serviceType));
  }

  @override
  Widget build(BuildContext context) {
    return SelectionArea(
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          heroTag: null,
          onPressed: initData,
          child: const Icon(Icons.refresh_outlined),
        ),
        body: AppDataTable(
          columns: <DataColumn>[
            DataColumn(label: Text(lTr(context).name)),
            DataColumn(label: Text(lTr(context).address)),
            DataColumn(label: Text(lTr(context).status)),
            DataColumn(label: Text(lTr(context).action)),
          ],
          rows: assembleData(),
          emptyIcon: Icons.hub_outlined,
        ),
      ),
    );
  }

  List<DataRow> assembleData() {
    // switch (widget.serviceType) {
    //   case ServiceType.Http:
    //     {
    //       state.pbListServiceHttp.clear();
    //       state.pbListServiceHttp.listService.addAll(resp.serviceList.listService);
    //     }
    //   case ServiceType.Grpc:
    //     {
    //       state.pbListServiceGrpc.clear();
    //       state.pbListServiceGrpc.listService.addAll(resp.serviceList.listService);
    //     }
    // }
    var readService = ref.read(serviceProvider.notifier);
    ref.watch(serviceProvider);
    List<DataRow> configDataRows = [];
    for (PBService element in widget.pbListService.listService) {
      configDataRows.add(
        DataRow(
          cells: <DataCell>[
            //remove prefix
            DataCell(Text(element.serviceRegistration.serviceName)),
            DataCell(Text(element.serviceRegistration.serviceAddr)),
            DataCell(getServiceStatus(element.status)),
            DataCell(
              AppTableAction(
                label: lTr(context).delete,
                icon: Icons.link_off_outlined,
                danger: true,
                onPressed: () async {
                  await readService.deregisterService(
                    DeregisterService_Input(service: element),
                  );
                },
              ),
            ),
          ],
        ),
      );
    }
    return configDataRows;
  }

  Widget getServiceStatus(PBService_ServiceStatus status) {
    switch (status) {
      case PBService_ServiceStatus.RUNNING:
        return AppStatusPill(
          label: lTr(context).running,
          color: const Color(0xFF22C55E),
        );
      case PBService_ServiceStatus.STOP:
        return AppStatusPill(
          label: lTr(context).stopped,
          color: AppPalette.danger,
        );
      case PBService_ServiceStatus.UNKNOWN:
        return AppStatusPill(
          label: lTr(context).unknown,
          color: AppPalette.warning,
        );
    }
    return AppStatusPill(
      label: lTr(context).unknown,
      color: AppPalette.warning,
    );
  }
}
