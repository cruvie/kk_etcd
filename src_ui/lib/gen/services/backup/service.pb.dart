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

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class BackupApi {
  final $pb.RpcClient _client;

  BackupApi(this._client);

  $async.Future<$0.AllKVsBackup_Output> allKVsBackup(
          $pb.ClientContext? ctx, $0.AllKVsBackup_Input request) =>
      _client.invoke<$0.AllKVsBackup_Output>(
          ctx, 'Backup', 'AllKVsBackup', request, $0.AllKVsBackup_Output());
  $async.Future<$1.AllKVsRestore_Output> allKVsRestore(
          $pb.ClientContext? ctx, $1.AllKVsRestore_Input request) =>
      _client.invoke<$1.AllKVsRestore_Output>(
          ctx, 'Backup', 'AllKVsRestore', request, $1.AllKVsRestore_Output());
  $async.Future<$2.Snapshot_Output> snapshot(
          $pb.ClientContext? ctx, $2.Snapshot_Input request) =>
      _client.invoke<$2.Snapshot_Output>(
          ctx, 'Backup', 'Snapshot', request, $2.Snapshot_Output());
  $async.Future<$3.SnapshotInfo_Output> snapshotInfo(
          $pb.ClientContext? ctx, $3.SnapshotInfo_Input request) =>
      _client.invoke<$3.SnapshotInfo_Output>(
          ctx, 'Backup', 'SnapshotInfo', request, $3.SnapshotInfo_Output());
  $async.Future<$4.SnapshotRestore_Output> snapshotRestore(
          $pb.ClientContext? ctx, $4.SnapshotRestore_Input request) =>
      _client.invoke<$4.SnapshotRestore_Output>(ctx, 'Backup',
          'SnapshotRestore', request, $4.SnapshotRestore_Output());
}
