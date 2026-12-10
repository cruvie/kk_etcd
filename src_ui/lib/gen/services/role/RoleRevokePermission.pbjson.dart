// This is a generated file - do not edit.
//
// Generated from services/role/RoleRevokePermission.proto.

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

@$core.Deprecated('Use roleRevokePermissionDescriptor instead')
const RoleRevokePermission$json = {
  '1': 'RoleRevokePermission',
  '3': [RoleRevokePermission_Input$json, RoleRevokePermission_Output$json],
};

@$core.Deprecated('Use roleRevokePermissionDescriptor instead')
const RoleRevokePermission_Input$json = {
  '1': 'Input',
  '2': [
    {'1': 'name', '3': 1, '4': 1, '5': 9, '10': 'name'},
    {'1': 'key', '3': 2, '4': 1, '5': 9, '10': 'key'},
    {'1': 'range_end', '3': 3, '4': 1, '5': 9, '10': 'rangeEnd'},
  ],
  '11': 2,
};

@$core.Deprecated('Use roleRevokePermissionDescriptor instead')
const RoleRevokePermission_Output$json = {
  '1': 'Output',
  '11': 2,
};

/// Descriptor for `RoleRevokePermission`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List roleRevokePermissionDescriptor = $convert.base64Decode(
    'ChRSb2xlUmV2b2tlUGVybWlzc2lvbhpMCgVJbnB1dBISCgRuYW1lGAEgASgJUgRuYW1lEhAKA2'
    'tleRgCIAEoCVIDa2V5EhsKCXJhbmdlX2VuZBgDIAEoCVIIcmFuZ2VFbmRYAhoKCgZPdXRwdXRY'
    'Ag==');
