// This is a generated file - do not edit.
//
// Generated from models/pb_user_kk_etcd.proto.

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

@$core.Deprecated('Use pBUserDescriptor instead')
const PBUser$json = {
  '1': 'PBUser',
  '2': [
    {'1': 'user_name', '3': 2, '4': 1, '5': 9, '10': 'userName'},
    {'1': 'password', '3': 3, '4': 1, '5': 9, '10': 'password'},
    {'1': 'roles', '3': 4, '4': 3, '5': 9, '10': 'roles'},
  ],
};

/// Descriptor for `PBUser`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pBUserDescriptor = $convert.base64Decode(
    'CgZQQlVzZXISGwoJdXNlcl9uYW1lGAIgASgJUgh1c2VyTmFtZRIaCghwYXNzd29yZBgDIAEoCV'
    'IIcGFzc3dvcmQSFAoFcm9sZXMYBCADKAlSBXJvbGVz');

@$core.Deprecated('Use pBListUserDescriptor instead')
const PBListUser$json = {
  '1': 'PBListUser',
  '2': [
    {
      '1': 'list_user',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.kk_etcd.PBUser',
      '10': 'listUser'
    },
  ],
};

/// Descriptor for `PBListUser`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pBListUserDescriptor = $convert.base64Decode(
    'CgpQQkxpc3RVc2VyEiwKCWxpc3RfdXNlchgBIAMoCzIPLmtrX2V0Y2QuUEJVc2VyUghsaXN0VX'
    'Nlcg==');
