// This is a generated file - do not edit.
//
// Generated from services/user/UserList.proto.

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

@$core.Deprecated('Use userListDescriptor instead')
const UserList$json = {
  '1': 'UserList',
  '3': [UserList_Input$json, UserList_Output$json],
};

@$core.Deprecated('Use userListDescriptor instead')
const UserList_Input$json = {
  '1': 'Input',
  '11': 2,
};

@$core.Deprecated('Use userListDescriptor instead')
const UserList_Output$json = {
  '1': 'Output',
  '2': [
    {
      '1': 'list_user',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kk_etcd.PBListUser',
      '10': 'listUser'
    },
  ],
  '11': 2,
};

/// Descriptor for `UserList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List userListDescriptor = $convert.base64Decode(
    'CghVc2VyTGlzdBoJCgVJbnB1dFgCGjwKBk91dHB1dBIwCglsaXN0X3VzZXIYASABKAsyEy5ra1'
    '9ldGNkLlBCTGlzdFVzZXJSCGxpc3RVc2VyWAI=');
