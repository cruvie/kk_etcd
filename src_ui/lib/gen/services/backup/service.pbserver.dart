// This is a generated file - do not edit.
//
// Generated from services/backup/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'AllKVsBackup.pb.dart' as $0;
import 'AllKVsRestore.pb.dart' as $1;
import 'Snapshot.pb.dart' as $2;
import 'SnapshotInfo.pb.dart' as $3;
import 'SnapshotRestore.pb.dart' as $4;
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class BackupServiceBase extends $pb.GeneratedService {
  $async.Future<$0.AllKVsBackup_Output> allKVsBackup(
      $pb.ServerContext ctx, $0.AllKVsBackup_Input request);
  $async.Future<$1.AllKVsRestore_Output> allKVsRestore(
      $pb.ServerContext ctx, $1.AllKVsRestore_Input request);
  $async.Future<$2.Snapshot_Output> snapshot(
      $pb.ServerContext ctx, $2.Snapshot_Input request);
  $async.Future<$3.SnapshotInfo_Output> snapshotInfo(
      $pb.ServerContext ctx, $3.SnapshotInfo_Input request);
  $async.Future<$4.SnapshotRestore_Output> snapshotRestore(
      $pb.ServerContext ctx, $4.SnapshotRestore_Input request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'AllKVsBackup':
        return $0.AllKVsBackup_Input();
      case 'AllKVsRestore':
        return $1.AllKVsRestore_Input();
      case 'Snapshot':
        return $2.Snapshot_Input();
      case 'SnapshotInfo':
        return $3.SnapshotInfo_Input();
      case 'SnapshotRestore':
        return $4.SnapshotRestore_Input();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'AllKVsBackup':
        return allKVsBackup(ctx, request as $0.AllKVsBackup_Input);
      case 'AllKVsRestore':
        return allKVsRestore(ctx, request as $1.AllKVsRestore_Input);
      case 'Snapshot':
        return snapshot(ctx, request as $2.Snapshot_Input);
      case 'SnapshotInfo':
        return snapshotInfo(ctx, request as $3.SnapshotInfo_Input);
      case 'SnapshotRestore':
        return snapshotRestore(ctx, request as $4.SnapshotRestore_Input);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => BackupServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => BackupServiceBase$messageJson;
}
