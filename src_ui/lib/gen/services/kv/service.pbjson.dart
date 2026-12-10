// This is a generated file - do not edit.
//
// Generated from services/kv/service.proto.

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

import '../../models/pb_kv_kk_etcd.pbjson.dart' as $4;
import 'KVDel.pbjson.dart' as $0;
import 'KVGet.pbjson.dart' as $1;
import 'KVList.pbjson.dart' as $2;
import 'KVPut.pbjson.dart' as $3;

const $core.Map<$core.String, $core.dynamic> KVServiceBase$json = {
  '1': 'KV',
  '2': [
    {
      '1': 'KVDel',
      '2': '.kk_etcd.KVDel.Input',
      '3': '.kk_etcd.KVDel.Output',
      '4': {}
    },
    {
      '1': 'KVGet',
      '2': '.kk_etcd.KVGet.Input',
      '3': '.kk_etcd.KVGet.Output',
      '4': {}
    },
    {
      '1': 'KVList',
      '2': '.kk_etcd.KVList.Input',
      '3': '.kk_etcd.KVList.Output',
      '4': {}
    },
    {
      '1': 'KVPut',
      '2': '.kk_etcd.KVPut.Input',
      '3': '.kk_etcd.KVPut.Output',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use kVServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    KVServiceBase$messageJson = {
  '.kk_etcd.KVDel.Input': $0.KVDel_Input$json,
  '.kk_etcd.KVDel.Output': $0.KVDel_Output$json,
  '.kk_etcd.KVGet.Input': $1.KVGet_Input$json,
  '.kk_etcd.KVGet.Output': $1.KVGet_Output$json,
  '.kk_etcd.PBKV': $4.PBKV$json,
  '.kk_etcd.KVList.Input': $2.KVList_Input$json,
  '.kk_etcd.KVList.Output': $2.KVList_Output$json,
  '.kk_etcd.PBListKV': $4.PBListKV$json,
  '.kk_etcd.KVPut.Input': $3.KVPut_Input$json,
  '.kk_etcd.KVPut.Output': $3.KVPut_Output$json,
};

/// Descriptor for `KV`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List kVServiceDescriptor = $convert.base64Decode(
    'CgJLVhI7CgVLVkRlbBIULmtrX2V0Y2QuS1ZEZWwuSW5wdXQaFS5ra19ldGNkLktWRGVsLk91dH'
    'B1dCIFiqYdAQESOwoFS1ZHZXQSFC5ra19ldGNkLktWR2V0LklucHV0GhUua2tfZXRjZC5LVkdl'
    'dC5PdXRwdXQiBYqmHQEBEj4KBktWTGlzdBIVLmtrX2V0Y2QuS1ZMaXN0LklucHV0GhYua2tfZX'
    'RjZC5LVkxpc3QuT3V0cHV0IgWKph0BARI7CgVLVlB1dBIULmtrX2V0Y2QuS1ZQdXQuSW5wdXQa'
    'FS5ra19ldGNkLktWUHV0Lk91dHB1dCIFiqYdAQE=');
