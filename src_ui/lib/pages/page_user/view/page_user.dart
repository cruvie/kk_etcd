import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kk_etcd/gen/services/user/UserDelete.pb.dart';
import 'package:kk_etcd/gen/models/pb_user_kk_etcd.pb.dart';

import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/pages/page_user/logic/state_user.dart';
import 'package:kk_etcd/ui/app_components.dart';

import 'cpts/add_role_dialog.dart';

class PageUser extends ConsumerStatefulWidget {
  const PageUser({super.key});

  @override
  ConsumerState<PageUser> createState() => _PageUserState();
}

class _PageUserState extends ConsumerState<PageUser> {
  @override
  void initState() {
    super.initState();
    initData();
  }

  Future<void> initData() async {
    await ref.read(userProvider.notifier).userList();
  }

  @override
  Widget build(BuildContext context) {
    ref.read(userProvider.notifier);
    ref.watch(userProvider);
    assembleData();
    return Scaffold(
      floatingActionButton: FloatingActionButton(
        heroTag: null,
        onPressed: initData,
        child: const Icon(Icons.refresh_outlined),
      ),
      body: SelectionArea(
        child: AppDataTable(
          columns: <DataColumn>[
            DataColumn(label: Text(lTr(context).name)),
            DataColumn(label: Text(lTr(context).role)),
            DataColumn(label: Text(lTr(context).action)),
          ],
          rows: assembleData(),
          emptyIcon: Icons.group_off_outlined,
        ),
      ),
    );
  }

  List<DataRow> assembleData() {
    List<DataRow> userDataRows = [];
    for (PBUser element in ref.watch(userProvider).pbListUser.listUser) {
      userDataRows.add(
        DataRow(
          cells: <DataCell>[
            DataCell(Text(element.userName)),
            DataCell(
              Wrap(
                spacing: 6,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  for (final role in element.roles) AppTag(label: role),
                  IconButton(
                    onPressed: () {
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AddRoleDialog(
                            userName: element.userName,
                            roles: List.from(element.roles),
                          );
                        },
                      );
                    },
                    icon: const Icon(Icons.add_circle_outline, size: 19),
                  ),
                ],
              ),
            ),
            DataCell(
              AppTableAction(
                label: lTr(context).delete,
                icon: Icons.delete_outline,
                danger: true,
                onPressed: () {
                  ref
                      .read(userProvider.notifier)
                      .userDelete(UserDelete_Input(userName: element.userName));
                },
              ),
            ),
          ],
        ),
      );
    }
    return userDataRows;
  }
}
