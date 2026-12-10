// This is a generated file - do not edit.
//
// Generated from services/role/service.proto.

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

import '../../models/pb_role_kk_etcd.pbjson.dart' as $6;
import 'RoleAdd.pbjson.dart' as $0;
import 'RoleDelete.pbjson.dart' as $1;
import 'RoleGet.pbjson.dart' as $2;
import 'RoleGrantPermission.pbjson.dart' as $3;
import 'RoleList.pbjson.dart' as $4;
import 'RoleRevokePermission.pbjson.dart' as $5;

const $core.Map<$core.String, $core.dynamic> RoleServiceBase$json = {
  '1': 'Role',
  '2': [
    {
      '1': 'RoleAdd',
      '2': '.kk_etcd.RoleAdd.Input',
      '3': '.kk_etcd.RoleAdd.Output',
      '4': {}
    },
    {
      '1': 'RoleDelete',
      '2': '.kk_etcd.RoleDelete.Input',
      '3': '.kk_etcd.RoleDelete.Output',
      '4': {}
    },
    {
      '1': 'RoleGet',
      '2': '.kk_etcd.RoleGet.Input',
      '3': '.kk_etcd.RoleGet.Output',
      '4': {}
    },
    {
      '1': 'RoleGrantPermission',
      '2': '.kk_etcd.RoleGrantPermission.Input',
      '3': '.kk_etcd.RoleGrantPermission.Output',
      '4': {}
    },
    {
      '1': 'RoleList',
      '2': '.kk_etcd.RoleList.Input',
      '3': '.kk_etcd.RoleList.Output',
      '4': {}
    },
    {
      '1': 'RoleRevokePermission',
      '2': '.kk_etcd.RoleRevokePermission.Input',
      '3': '.kk_etcd.RoleRevokePermission.Output',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use roleServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    RoleServiceBase$messageJson = {
  '.kk_etcd.RoleAdd.Input': $0.RoleAdd_Input$json,
  '.kk_etcd.RoleAdd.Output': $0.RoleAdd_Output$json,
  '.kk_etcd.RoleDelete.Input': $1.RoleDelete_Input$json,
  '.kk_etcd.RoleDelete.Output': $1.RoleDelete_Output$json,
  '.kk_etcd.RoleGet.Input': $2.RoleGet_Input$json,
  '.kk_etcd.RoleGet.Output': $2.RoleGet_Output$json,
  '.kk_etcd.PBRole': $6.PBRole$json,
  '.kk_etcd.PBPermission': $6.PBPermission$json,
  '.kk_etcd.RoleGrantPermission.Input': $3.RoleGrantPermission_Input$json,
  '.kk_etcd.RoleGrantPermission.Output': $3.RoleGrantPermission_Output$json,
  '.kk_etcd.RoleList.Input': $4.RoleList_Input$json,
  '.kk_etcd.RoleList.Output': $4.RoleList_Output$json,
  '.kk_etcd.PBListRole': $6.PBListRole$json,
  '.kk_etcd.RoleRevokePermission.Input': $5.RoleRevokePermission_Input$json,
  '.kk_etcd.RoleRevokePermission.Output': $5.RoleRevokePermission_Output$json,
};

/// Descriptor for `Role`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List roleServiceDescriptor = $convert.base64Decode(
    'CgRSb2xlEkEKB1JvbGVBZGQSFi5ra19ldGNkLlJvbGVBZGQuSW5wdXQaFy5ra19ldGNkLlJvbG'
    'VBZGQuT3V0cHV0IgWKph0BARJKCgpSb2xlRGVsZXRlEhkua2tfZXRjZC5Sb2xlRGVsZXRlLklu'
    'cHV0Ghoua2tfZXRjZC5Sb2xlRGVsZXRlLk91dHB1dCIFiqYdAQESQQoHUm9sZUdldBIWLmtrX2'
    'V0Y2QuUm9sZUdldC5JbnB1dBoXLmtrX2V0Y2QuUm9sZUdldC5PdXRwdXQiBYqmHQEBEmUKE1Jv'
    'bGVHcmFudFBlcm1pc3Npb24SIi5ra19ldGNkLlJvbGVHcmFudFBlcm1pc3Npb24uSW5wdXQaIy'
    '5ra19ldGNkLlJvbGVHcmFudFBlcm1pc3Npb24uT3V0cHV0IgWKph0BARJECghSb2xlTGlzdBIX'
    'LmtrX2V0Y2QuUm9sZUxpc3QuSW5wdXQaGC5ra19ldGNkLlJvbGVMaXN0Lk91dHB1dCIFiqYdAQ'
    'ESaAoUUm9sZVJldm9rZVBlcm1pc3Npb24SIy5ra19ldGNkLlJvbGVSZXZva2VQZXJtaXNzaW9u'
    'LklucHV0GiQua2tfZXRjZC5Sb2xlUmV2b2tlUGVybWlzc2lvbi5PdXRwdXQiBYqmHQEB');
