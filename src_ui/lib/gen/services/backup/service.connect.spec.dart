//
//  Generated code. Do not modify.
//  source: services/backup/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "AllKVsBackup.pb.dart" as servicesbackupAllKVsBackup;
import "AllKVsRestore.pb.dart" as servicesbackupAllKVsRestore;
import "Snapshot.pb.dart" as servicesbackupSnapshot;
import "SnapshotInfo.pb.dart" as servicesbackupSnapshotInfo;
import "SnapshotRestore.pb.dart" as servicesbackupSnapshotRestore;

abstract final class Backup {
  /// Fully-qualified name of the Backup service.
  static const name = 'kk_etcd.Backup';

  static const allKVsBackup = connect.Spec(
    '/$name/AllKVsBackup',
    connect.StreamType.unary,
    servicesbackupAllKVsBackup.AllKVsBackup_Input.new,
    servicesbackupAllKVsBackup.AllKVsBackup_Output.new,
  );

  static const allKVsRestore = connect.Spec(
    '/$name/AllKVsRestore',
    connect.StreamType.unary,
    servicesbackupAllKVsRestore.AllKVsRestore_Input.new,
    servicesbackupAllKVsRestore.AllKVsRestore_Output.new,
  );

  static const snapshot = connect.Spec(
    '/$name/Snapshot',
    connect.StreamType.unary,
    servicesbackupSnapshot.Snapshot_Input.new,
    servicesbackupSnapshot.Snapshot_Output.new,
  );

  static const snapshotInfo = connect.Spec(
    '/$name/SnapshotInfo',
    connect.StreamType.unary,
    servicesbackupSnapshotInfo.SnapshotInfo_Input.new,
    servicesbackupSnapshotInfo.SnapshotInfo_Output.new,
  );

  static const snapshotRestore = connect.Spec(
    '/$name/SnapshotRestore',
    connect.StreamType.unary,
    servicesbackupSnapshotRestore.SnapshotRestore_Input.new,
    servicesbackupSnapshotRestore.SnapshotRestore_Output.new,
  );
}
