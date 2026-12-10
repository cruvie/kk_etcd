// This is a generated file - do not edit.
//
// Generated from services/user/Login.proto.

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

@$core.Deprecated('Use loginDescriptor instead')
const Login$json = {
  '1': 'Login',
  '3': [Login_Input$json, Login_Output$json],
};

@$core.Deprecated('Use loginDescriptor instead')
const Login_Input$json = {
  '1': 'Input',
  '2': [
    {'1': 'user_name', '3': 1, '4': 1, '5': 9, '10': 'userName'},
    {'1': 'password', '3': 2, '4': 1, '5': 9, '10': 'password'},
  ],
  '11': 2,
};

@$core.Deprecated('Use loginDescriptor instead')
const Login_Output$json = {
  '1': 'Output',
  '2': [
    {'1': 'token', '3': 1, '4': 1, '5': 9, '10': 'token'},
  ],
  '11': 2,
};

/// Descriptor for `Login`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List loginDescriptor = $convert.base64Decode(
    'CgVMb2dpbhpCCgVJbnB1dBIbCgl1c2VyX25hbWUYASABKAlSCHVzZXJOYW1lEhoKCHBhc3N3b3'
    'JkGAIgASgJUghwYXNzd29yZFgCGiAKBk91dHB1dBIUCgV0b2tlbhgBIAEoCVIFdG9rZW5YAg==');
