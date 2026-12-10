// This is a generated file - do not edit.
//
// Generated from services/backup/Snapshot.proto.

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

@$core.Deprecated('Use snapshotDescriptor instead')
const Snapshot$json = {
  '1': 'Snapshot',
  '3': [Snapshot_Input$json, Snapshot_Output$json],
};

@$core.Deprecated('Use snapshotDescriptor instead')
const Snapshot_Input$json = {
  '1': 'Input',
  '11': 2,
};

@$core.Deprecated('Use snapshotDescriptor instead')
const Snapshot_Output$json = {
  '1': 'Output',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'file', '3': 2, '4': 1, '5': 12, '10': 'file'},
  ],
  '11': 2,
};

/// Descriptor for `Snapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List snapshotDescriptor = $convert.base64Decode(
    'CghTbmFwc2hvdBoJCgVJbnB1dFgCGjIKBk91dHB1dBISCgRuYW1lGAEgASgJUgRuYW1lEhIKBG'
    'ZpbGUYAiABKAxSBGZpbGVYAg==');
