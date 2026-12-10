//
//  Generated code. Do not modify.
//  source: services/backup/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "AllKVsBackup.pb.dart" as servicesbackupAllKVsBackup;
import "service.connect.spec.dart" as specs;
import "AllKVsRestore.pb.dart" as servicesbackupAllKVsRestore;
import "Snapshot.pb.dart" as servicesbackupSnapshot;
import "SnapshotInfo.pb.dart" as servicesbackupSnapshotInfo;
import "SnapshotRestore.pb.dart" as servicesbackupSnapshotRestore;

extension type BackupClient (connect.Transport _transport) {
  Future<servicesbackupAllKVsBackup.AllKVsBackup_Output> allKVsBackup(
    servicesbackupAllKVsBackup.AllKVsBackup_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Backup.allKVsBackup,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesbackupAllKVsRestore.AllKVsRestore_Output> allKVsRestore(
    servicesbackupAllKVsRestore.AllKVsRestore_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Backup.allKVsRestore,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesbackupSnapshot.Snapshot_Output> snapshot(
    servicesbackupSnapshot.Snapshot_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Backup.snapshot,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesbackupSnapshotInfo.SnapshotInfo_Output> snapshotInfo(
    servicesbackupSnapshotInfo.SnapshotInfo_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Backup.snapshotInfo,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesbackupSnapshotRestore.SnapshotRestore_Output> snapshotRestore(
    servicesbackupSnapshotRestore.SnapshotRestore_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Backup.snapshotRestore,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
