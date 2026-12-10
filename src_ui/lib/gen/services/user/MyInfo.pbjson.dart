// This is a generated file - do not edit.
//
// Generated from services/user/MyInfo.proto.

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

@$core.Deprecated('Use myInfoDescriptor instead')
const MyInfo$json = {
  '1': 'MyInfo',
  '3': [MyInfo_Input$json, MyInfo_Output$json],
};

@$core.Deprecated('Use myInfoDescriptor instead')
const MyInfo_Input$json = {
  '1': 'Input',
  '11': 2,
};

@$core.Deprecated('Use myInfoDescriptor instead')
const MyInfo_Output$json = {
  '1': 'Output',
  '2': [
    {'1': 'user_name', '3': 2, '4': 1, '5': 9, '10': 'userName'},
    {'1': 'roles', '3': 4, '4': 3, '5': 9, '10': 'roles'},
  ],
  '11': 2,
};

/// Descriptor for `MyInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List myInfoDescriptor = $convert.base64Decode(
    'CgZNeUluZm8aCQoFSW5wdXRYAho9CgZPdXRwdXQSGwoJdXNlcl9uYW1lGAIgASgJUgh1c2VyTm'
    'FtZRIUCgVyb2xlcxgEIAMoCVIFcm9sZXNYAg==');
