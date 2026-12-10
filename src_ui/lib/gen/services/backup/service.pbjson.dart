// This is a generated file - do not edit.
//
// Generated from services/backup/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

import 'AllKVsBackup.pbjson.dart' as $0;
import 'AllKVsRestore.pbjson.dart' as $1;
import 'Snapshot.pbjson.dart' as $2;
import 'SnapshotInfo.pbjson.dart' as $3;
import 'SnapshotRestore.pbjson.dart' as $4;

const $core.Map<$core.String, $core.dynamic> BackupServiceBase$json = {
  '1': 'Backup',
  '2': [
    {
      '1': 'AllKVsBackup',
      '2': '.kk_etcd.AllKVsBackup.Input',
      '3': '.kk_etcd.AllKVsBackup.Output',
      '4': {}
    },
    {
      '1': 'AllKVsRestore',
      '2': '.kk_etcd.AllKVsRestore.Input',
      '3': '.kk_etcd.AllKVsRestore.Output',
      '4': {}
    },
    {
      '1': 'Snapshot',
      '2': '.kk_etcd.Snapshot.Input',
      '3': '.kk_etcd.Snapshot.Output',
      '4': {}
    },
    {
      '1': 'SnapshotInfo',
      '2': '.kk_etcd.SnapshotInfo.Input',
      '3': '.kk_etcd.SnapshotInfo.Output',
      '4': {}
    },
    {
      '1': 'SnapshotRestore',
      '2': '.kk_etcd.SnapshotRestore.Input',
      '3': '.kk_etcd.SnapshotRestore.Output',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use backupServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    BackupServiceBase$messageJson = {
  '.kk_etcd.AllKVsBackup.Input': $0.AllKVsBackup_Input$json,
  '.kk_etcd.AllKVsBackup.Output': $0.AllKVsBackup_Output$json,
  '.kk_etcd.AllKVsRestore.Input': $1.AllKVsRestore_Input$json,
  '.kk_etcd.AllKVsRestore.Output': $1.AllKVsRestore_Output$json,
  '.kk_etcd.Snapshot.Input': $2.Snapshot_Input$json,
  '.kk_etcd.Snapshot.Output': $2.Snapshot_Output$json,
  '.kk_etcd.SnapshotInfo.Input': $3.SnapshotInfo_Input$json,
  '.kk_etcd.SnapshotInfo.Output': $3.SnapshotInfo_Output$json,
  '.kk_etcd.SnapshotRestore.Input': $4.SnapshotRestore_Input$json,
  '.kk_etcd.SnapshotRestore.Output': $4.SnapshotRestore_Output$json,
};

/// Descriptor for `Backup`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List backupServiceDescriptor = $convert.base64Decode(
    'CgZCYWNrdXASUAoMQWxsS1ZzQmFja3VwEhsua2tfZXRjZC5BbGxLVnNCYWNrdXAuSW5wdXQaHC'
    '5ra19ldGNkLkFsbEtWc0JhY2t1cC5PdXRwdXQiBYqmHQEBElMKDUFsbEtWc1Jlc3RvcmUSHC5r'
    'a19ldGNkLkFsbEtWc1Jlc3RvcmUuSW5wdXQaHS5ra19ldGNkLkFsbEtWc1Jlc3RvcmUuT3V0cH'
    'V0IgWKph0BARJECghTbmFwc2hvdBIXLmtrX2V0Y2QuU25hcHNob3QuSW5wdXQaGC5ra19ldGNk'
    'LlNuYXBzaG90Lk91dHB1dCIFiqYdAQESUAoMU25hcHNob3RJbmZvEhsua2tfZXRjZC5TbmFwc2'
    'hvdEluZm8uSW5wdXQaHC5ra19ldGNkLlNuYXBzaG90SW5mby5PdXRwdXQiBYqmHQEBElkKD1Nu'
    'YXBzaG90UmVzdG9yZRIeLmtrX2V0Y2QuU25hcHNob3RSZXN0b3JlLklucHV0Gh8ua2tfZXRjZC'
    '5TbmFwc2hvdFJlc3RvcmUuT3V0cHV0IgWKph0BAQ==');
