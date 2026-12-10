// This is a generated file - do not edit.
//
// Generated from models/pb_kv_kk_etcd.proto.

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

@$core.Deprecated('Use pBKVDescriptor instead')
const PBKV$json = {
  '1': 'PBKV',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
};

/// Descriptor for `PBKV`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pBKVDescriptor = $convert.base64Decode(
    'CgRQQktWEhAKA2tleRgBIAEoCVIDa2V5EhQKBXZhbHVlGAIgASgJUgV2YWx1ZQ==');

@$core.Deprecated('Use pBListKVDescriptor instead')
const PBListKV$json = {
  '1': 'PBListKV',
  '2': [
    {
      '1': 'list_kv',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.kk_etcd.PBKV',
      '10': 'listKv'
    },
  ],
};

/// Descriptor for `PBListKV`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pBListKVDescriptor = $convert.base64Decode(
    'CghQQkxpc3RLVhImCgdsaXN0X2t2GAEgAygLMg0ua2tfZXRjZC5QQktWUgZsaXN0S3Y=');
