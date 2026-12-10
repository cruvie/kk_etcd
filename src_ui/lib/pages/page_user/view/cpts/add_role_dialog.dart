import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:go_router/go_router.dart';
import 'package:kk_etcd/gen/services/user/UserGrantRole.pb.dart';
import 'package:kk_etcd/gen/models/pb_role_kk_etcd.pb.dart';
import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/pages/page_role/logic/state_role.dart';
import 'package:kk_etcd/pages/page_user/logic/state_user.dart';

class AddRoleDialog extends ConsumerStatefulWidget {
  const AddRoleDialog({super.key, required this.userName, required this.roles});

  final String userName;
  final List<String> roles;

  @override
  ConsumerState<AddRoleDialog> createState() => _AddRoleDialogState();
}

class _AddRoleDialogState extends ConsumerState<AddRoleDialog> {
  @override
  void initState() {
    super.initState();
    ref.read(roleProvider.notifier).roleList();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: Wrap(
        alignment: WrapAlignment.start,
        children: ref.watch(roleProvider).pbListRole.list.map((PBRole value) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox(
                value: widget.roles.contains(value.name),
                onChanged: (bool? isChecked) {
                  setState(() {
                    if (isChecked != null && isChecked) {
                      widget.roles.add(value.name);
                    } else {
                      widget.roles.remove(value.name);
                    }
                  });
                },
              ),
              Text(value.name),
              const SizedBox(width: 20),
            ],
          );
        }).toList(),
      ),
      actions: [
        OutlinedButton(
          onPressed: () {
            context.pop();
          },
          child: Text(lTr(context).buttonCancel),
        ),
        ElevatedButton(
          onPressed: () {
            if (widget.userName.isEmpty) return;
            ref
                .read(userProvider.notifier)
                .userGrantRole(
                  UserGrantRole_Input(
                    userName: widget.userName,
                    roles: widget.roles,
                  ),
                );
            context.pop();
          },
          child: Text(lTr(context).buttonOK),
        ),
      ],
    );
  }
}
