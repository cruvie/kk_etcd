// This is a generated file - do not edit.
//
// Generated from services/kv/KVPut.proto.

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

@$core.Deprecated('Use kVPutDescriptor instead')
const KVPut$json = {
  '1': 'KVPut',
  '3': [KVPut_Input$json, KVPut_Output$json],
};

@$core.Deprecated('Use kVPutDescriptor instead')
const KVPut_Input$json = {
  '1': 'Input',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '11': 2,
};

@$core.Deprecated('Use kVPutDescriptor instead')
const KVPut_Output$json = {
  '1': 'Output',
  '11': 2,
};

/// Descriptor for `KVPut`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List kVPutDescriptor = $convert.base64Decode(
    'CgVLVlB1dBoxCgVJbnB1dBIQCgNrZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCVIFdmFsdW'
    'VYAhoKCgZPdXRwdXRYAg==');
