import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kk_etcd/gen/services/kv/KVDel.pb.dart';
import 'package:kk_etcd/gen/services/kv/KVGet.pb.dart';
import 'package:kk_etcd/gen/services/kv/KVList.pb.dart';
import 'package:kk_etcd/gen/models/pb_kv_kk_etcd.pb.dart';

import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/pages/page_kv/logic/state_kv.dart';
import 'package:kk_etcd/ui/app_components.dart';

import 'cpts/kv_edit.dart';

class PageKV extends ConsumerStatefulWidget {
  const PageKV({super.key});

  @override
  ConsumerState<PageKV> createState() => _PageKVState();
}

class _PageKVState extends ConsumerState<PageKV> {
  @override
  void initState() {
    super.initState();
    initData();
  }

  Future<void> initData() async {
    await ref.read(kVProvider.notifier).kVList(KVList_Input());
  }

  @override
  Widget build(BuildContext context) {
    ref.read(kVProvider.notifier);
    ref.watch(kVProvider);
    return SelectionArea(
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          heroTag: null,
          onPressed: initData,
          child: const Icon(Icons.refresh_outlined),
        ),
        body: Row(
          children: [
            Expanded(
              child: AppDataTable(
                columns: <DataColumn>[
                  DataColumn(label: Text(lTr(context).name)),
                  DataColumn(label: Text(lTr(context).action)),
                ],
                rows: assembleData(),
                emptyIcon: Icons.key_off_outlined,
              ),
            ),
            const Expanded(child: KVEdit()),
          ],
        ),
      ),
    );
  }

  List<DataRow> assembleData() {
    var readKV = ref.read(kVProvider.notifier);
    var watchKV = ref.watch(kVProvider);
    List<DataRow> kvDataRows = [];
    for (PBKV element in watchKV.pbKVList.listKv) {
      kvDataRows.add(
        DataRow(
          cells: <DataCell>[
            DataCell(Text(element.key, overflow: TextOverflow.visible)),
            DataCell(
              Wrap(
                spacing: 4,
                children: [
                  AppTableAction(
                    label: lTr(context).view,
                    icon: Icons.visibility_outlined,
                    onPressed: () {
                      readKV.kVGet(KVGet_Input(key: element.key));
                    },
                  ),
                  AppTableAction(
                    label: lTr(context).delete,
                    icon: Icons.delete_outline,
                    danger: true,
                    onPressed: () {
                      readKV.kVDel(KVDel_Input(key: element.key));
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
    return kvDataRows;
  }
}
