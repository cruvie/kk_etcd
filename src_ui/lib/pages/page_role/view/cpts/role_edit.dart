import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kk_etcd/gen/services/role/RoleGrantPermission.pb.dart';
import 'package:kk_etcd/gen/services/role/RoleRevokePermission.pb.dart';
import 'package:kk_etcd/gen/models/pb_role_kk_etcd.pb.dart';

import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/pages/page_role/logic/state_role.dart';
import 'package:kk_etcd/utils/tools/util_permission.dart';
import 'package:kk_etcd/ui/app_components.dart';

class RoleEdit extends ConsumerStatefulWidget {
  const RoleEdit({super.key});

  @override
  ConsumerState<RoleEdit> createState() => _RoleEditState();
}

class _RoleEditState extends ConsumerState<RoleEdit> {
  @override
  Widget build(BuildContext context) {
    ref.read(roleProvider.notifier);
    var watchRole = ref.watch(roleProvider);

    return Scaffold(
      body: Column(
        children: [
          AppCard(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Text("${lTr(context).role}:"),
                const SizedBox(width: 5),
                Text(watchRole.currentRole.name),
                IconButton(
                  onPressed: () {
                    if (watchRole.currentRole.name.isEmpty) {
                      AppSnackBar.warn(
                        context,
                        const Text('select a role first!'),
                      );
                      return;
                    }
                    addPermDialog();
                  },
                  icon: const Icon(
                    Icons.add_circle_outline,
                    color: Colors.blue,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              children: [
                AppCard(
                  padding: const EdgeInsets.all(20),
                  child: AppDataTable(
                    columns: <DataColumn>[
                      DataColumn(label: Text(lTr(context).key)),
                      DataColumn(label: Text(lTr(context).rangeEnd)),
                      DataColumn(label: Text(lTr(context).permission)),
                      DataColumn(label: Text(lTr(context).action)),
                    ],
                    rows: assembleData(),
                    emptyIcon: Icons.rule_outlined,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  List<DataRow> assembleData() {
    var readRole = ref.read(roleProvider.notifier);
    var watchRole = ref.watch(roleProvider);
    List<DataRow> configDataRows = [];
    for (PBPermission element in watchRole.currentRole.perms) {
      configDataRows.add(
        DataRow(
          cells: <DataCell>[
            DataCell(Text(element.key)),
            DataCell(Text(element.rangeEnd)),
            DataCell(
              Text(
                UtilPermission.getPermissionType(
                  context,
                  element.permissionType,
                ),
              ),
            ),
            DataCell(
              AppTableAction(
                label: lTr(context).delete,
                icon: Icons.delete_outline,
                danger: true,
                onPressed: () async {
                  bool ok = await readRole.roleRevokePermission(
                    RoleRevokePermission_Input(
                      name: watchRole.currentRole.name,
                      key: element.key,
                      rangeEnd: element.rangeEnd,
                    ),
                  );
                  if (ok) {
                    watchRole.currentRole.perms.removeWhere((e) {
                      return e.key == element.key &&
                          e.rangeEnd == element.rangeEnd;
                    });
                    readRole.setCurrentRole(
                      PBRole(
                        name: watchRole.currentRole.name,
                        perms: watchRole.currentRole.perms,
                      ),
                    );
                  }
                },
              ),
            ),
          ],
        ),
      );
    }
    return configDataRows;
  }

  void addPermDialog() {
    int permissionREAD = 0;
    int permissionWRITE = 1;
    int permissionREADWRITE = 2;
    final formKey = GlobalKey<FormState>();

    var readRole = ref.read(roleProvider.notifier);
    var watchRole = ref.watch(roleProvider);
    PBPermission inputPerm = PBPermission();
    showAppDialog(
      context,
      StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
          // Dialog content can update local state through setState.
          return AppAlertDialog(
            title: null,
            content: Form(
              key: formKey,
              child: Column(
                children: [
                  AppCard(
                    padding: const EdgeInsets.all(20),
                    child: TextFormField(
                      initialValue: watchRole.currentRole.name,
                      keyboardType: TextInputType.multiline,
                      decoration: InputDecoration(
                        icon: Text(lTr(context).role),
                      ),
                      readOnly: true,
                      maxLines: 10,
                      minLines: 1,
                    ),
                  ),
                  AppCard(
                    padding: const EdgeInsets.all(20),
                    child: TextFormField(
                      keyboardType: TextInputType.multiline,
                      decoration: InputDecoration(icon: Text(lTr(context).key)),
                      maxLines: 10,
                      minLines: 1,
                      validator: (String? value) {
                        if (value == null || value.isEmpty) {
                          return 'key could empty';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        inputPerm.key = value;
                      },
                    ),
                  ),
                  AppCard(
                    padding: const EdgeInsets.all(20),
                    child: TextFormField(
                      keyboardType: TextInputType.multiline,
                      decoration: InputDecoration(
                        icon: Text(lTr(context).rangeEnd),
                      ),
                      maxLines: 10,
                      minLines: 1,
                      onChanged: (value) {
                        inputPerm.rangeEnd = value;
                      },
                    ),
                  ),
                  AppCard(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Text(lTr(context).permission),
                        Flexible(
                          child: RadioGroup<int>(
                            groupValue: inputPerm.permissionType,
                            onChanged: (value) {
                              setState(() {
                                inputPerm.permissionType = value!;
                              });
                            },
                            child: Column(
                              children: [
                                RadioListTile(
                                  title: Text(lTr(context).read),
                                  value: permissionREAD,
                                ),
                                RadioListTile(
                                  title: Text(lTr(context).write),
                                  value: permissionWRITE,
                                ),
                                RadioListTile(
                                  title: Text(lTr(context).readWrite),
                                  value: permissionREADWRITE,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            confirmFunc: () async {
              if (formKey.currentState!.validate()) {
                bool ok = await readRole.roleGrantPermission(
                  RoleGrantPermission_Input(
                    name: watchRole.currentRole.name,
                    perm: inputPerm,
                  ),
                );
                if (ok) {
                  watchRole.currentRole.perms.add(inputPerm);
                  readRole.setCurrentRole(
                    PBRole(
                      name: watchRole.currentRole.name,
                      perms: watchRole.currentRole.perms,
                    ),
                  );
                  return Future.value(true);
                }
              }
              return Future.value(false);
            },
          );
        },
      ),
    );
  }
}
