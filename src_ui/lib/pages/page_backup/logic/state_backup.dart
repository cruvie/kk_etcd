import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:kk_etcd/gen/services/backup/AllKVsBackup.pb.dart';
import 'package:kk_etcd/gen/services/backup/AllKVsRestore.pb.dart';
import 'package:kk_etcd/gen/services/backup/Snapshot.pb.dart';
import 'package:kk_etcd/gen/services/backup/SnapshotInfo.pb.dart';
import 'package:kk_etcd/gen/services/backup/SnapshotRestore.pb.dart';
import 'package:kk_etcd/gen/models/pb_service_kk_etcd.pb.dart';
import 'package:kk_etcd/page_routes/router_util.dart';
import 'package:kk_etcd/utils/connect/client.dart';

import 'package:kk_kit/kk_util/log.dart';
import 'package:kk_etcd/ui/app_components.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'state_backup.g.dart';

class StateBackup {
  PBListService pbListService = PBListService();
}

@riverpod
class Backup extends _$Backup {
  @override
  StateBackup build() {
    return StateBackup();
  }

  Future<Snapshot_Output> snapshot(Snapshot_Input param) async {
    Snapshot_Output resp = Snapshot_Output();
    try {
      resp = await backupClientStub.snapshot(param);
    } catch (e) {
      log.info("snapshot $e");
      AppSnackBar.error(getGlobalCtx(), const Text('failed to snapshot'));
    }
    return resp;
  }

  Future<String> snapshotRestore(SnapshotRestore_Input param) async {
    SnapshotRestore_Output resp = SnapshotRestore_Output();
    try {
      resp = await backupClientStub.snapshotRestore(param);
    } catch (e) {
      log.info("snapshotRestore $e");
      AppSnackBar.error(
        getGlobalCtx(),
        const Text('failed to get snapshotRestore'),
      );
    }
    return resp.cmdStr;
  }

  Future<String> snapshotInfo(SnapshotInfo_Input param) async {
    SnapshotInfo_Output resp = SnapshotInfo_Output();
    try {
      resp = await backupClientStub.snapshotInfo(param);
    } catch (e) {
      log.info("snapshotInfo $e");
    }
    return resp.info;
  }

  Future<AllKVsBackup_Output> allKVsBackup(AllKVsBackup_Input param) async {
    AllKVsBackup_Output resp = AllKVsBackup_Output();
    try {
      resp = await backupClientStub.allKVsBackup(param);
    } catch (e) {
      log.info("allKVsBackup $e");
    }
    return resp;
  }

  Future<bool> allKVsRestore(AllKVsRestore_Input param) async {
    bool succeed = false;
    try {
      await backupClientStub.allKVsRestore(param);
      AppSnackBar.ok(
        getGlobalCtx(),
        const Text("restore succeed"),
        duration: const Duration(seconds: 10),
      );
      succeed = true;
    } catch (e) {
      log.info("allKVsRestore $e");
      AppSnackBar.error(
        getGlobalCtx(),
        const Text('failed to AllKVsRestore'),
        duration: const Duration(seconds: 10),
      );
    }
    return succeed;
  }
}
