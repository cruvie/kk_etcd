// This is a generated file - do not edit.
//
// Generated from models/pb_role_kk_etcd.proto.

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

@$core.Deprecated('Use pBRoleDescriptor instead')
const PBRole$json = {
  '1': 'PBRole',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {
      '1': 'perms',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.kk_etcd.PBPermission',
      '10': 'perms'
    },
  ],
};

/// Descriptor for `PBRole`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pBRoleDescriptor = $convert.base64Decode(
    'CgZQQlJvbGUSEgoEbmFtZRgBIAEoCVIEbmFtZRIrCgVwZXJtcxgCIAMoCzIVLmtrX2V0Y2QuUE'
    'JQZXJtaXNzaW9uUgVwZXJtcw==');

@$core.Deprecated('Use pBPermissionDescriptor instead')
const PBPermission$json = {
  '1': 'PBPermission',
  '2': [
    {'1': 'key', '3': 2, '4': 1, '5': 9, '10': 'key'},
    {'1': 'range_end', '3': 3, '4': 1, '5': 9, '10': 'rangeEnd'},
    {'1': 'permission_type', '3': 4, '4': 1, '5': 5, '10': 'permissionType'},
  ],
};

/// Descriptor for `PBPermission`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pBPermissionDescriptor = $convert.base64Decode(
    'CgxQQlBlcm1pc3Npb24SEAoDa2V5GAIgASgJUgNrZXkSGwoJcmFuZ2VfZW5kGAMgASgJUghyYW'
    '5nZUVuZBInCg9wZXJtaXNzaW9uX3R5cGUYBCABKAVSDnBlcm1pc3Npb25UeXBl');

@$core.Deprecated('Use pBListRoleDescriptor instead')
const PBListRole$json = {
  '1': 'PBListRole',
  '2': [
    {
      '1': 'list',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.kk_etcd.PBRole',
      '10': 'list'
    },
  ],
};

/// Descriptor for `PBListRole`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pBListRoleDescriptor = $convert.base64Decode(
    'CgpQQkxpc3RSb2xlEiMKBGxpc3QYASADKAsyDy5ra19ldGNkLlBCUm9sZVIEbGlzdA==');
