import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kk_etcd/gen/services/role/RoleDelete.pb.dart';

import 'package:kk_etcd/gen/models/pb_role_kk_etcd.pb.dart';
import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/pages/page_role/logic/state_role.dart';
import 'package:kk_etcd/ui/app_components.dart';

import 'cpts/role_edit.dart';

class PageRole extends ConsumerStatefulWidget {
  const PageRole({super.key});

  @override
  ConsumerState<PageRole> createState() => _PageRoleState();
}

class _PageRoleState extends ConsumerState<PageRole> {
  @override
  void initState() {
    super.initState();
    initData();
  }

  Future<void> initData() async {
    await ref.read(roleProvider.notifier).roleList();
  }

  @override
  Widget build(BuildContext context) {
    ref.read(roleProvider.notifier);
    ref.watch(roleProvider);
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 2,
            child: AppDataTable(
              columns: <DataColumn>[
                DataColumn(label: Text(lTr(context).role)),
                DataColumn(label: Text(lTr(context).action)),
              ],
              rows: assembleData(),
              emptyIcon: Icons.admin_panel_settings_outlined,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              FloatingActionButton(
                heroTag: null,
                onPressed: initData,
                child: const Icon(Icons.refresh_outlined),
              ),
            ],
          ),
          const Divider(),
          const Expanded(flex: 3, child: RoleEdit()),
        ],
      ),
    );
  }

  List<DataRow> assembleData() {
    var readRole = ref.read(roleProvider.notifier);
    var watchRole = ref.watch(roleProvider);
    List<DataRow> configDataRows = [];
    for (PBRole element in watchRole.pbListRole.list) {
      configDataRows.add(
        DataRow(
          cells: <DataCell>[
            DataCell(Text(element.name)),
            DataCell(
              Wrap(
                spacing: 4,
                children: [
                  AppTableAction(
                    label: lTr(context).view,
                    icon: Icons.visibility_outlined,
                    onPressed: () {
                      readRole.setCurrentRole(element);
                    },
                  ),
                  AppTableAction(
                    label: lTr(context).delete,
                    icon: Icons.delete_outline,
                    danger: true,
                    onPressed: () {
                      readRole.roleDelete(RoleDelete_Input(name: element.name));
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
    return configDataRows;
  }
}
