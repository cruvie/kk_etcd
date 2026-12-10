// This is a generated file - do not edit.
//
// Generated from models/pb_service_kk_etcd.proto.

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

@$core.Deprecated('Use pBServiceDescriptor instead')
const PBService$json = {
  '1': 'PBService',
  '2': [
    {
      '1': 'service_registration',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kk_etcd.PBServiceRegistration',
      '10': 'serviceRegistration'
    },
    {
      '1': 'status',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.kk_etcd.PBService.ServiceStatus',
      '10': 'status'
    },
  ],
  '4': [PBService_ServiceStatus$json],
};

@$core.Deprecated('Use pBServiceDescriptor instead')
const PBService_ServiceStatus$json = {
  '1': 'ServiceStatus',
  '2': [
    {'1': 'UNKNOWN', '2': 0},
    {'1': 'RUNNING', '2': 1},
    {'1': 'STOP', '2': 2},
  ],
};

/// Descriptor for `PBService`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pBServiceDescriptor = $convert.base64Decode(
    'CglQQlNlcnZpY2USUQoUc2VydmljZV9yZWdpc3RyYXRpb24YASABKAsyHi5ra19ldGNkLlBCU2'
    'VydmljZVJlZ2lzdHJhdGlvblITc2VydmljZVJlZ2lzdHJhdGlvbhI4CgZzdGF0dXMYBSABKA4y'
    'IC5ra19ldGNkLlBCU2VydmljZS5TZXJ2aWNlU3RhdHVzUgZzdGF0dXMiMwoNU2VydmljZVN0YX'
    'R1cxILCgdVTktOT1dOEAASCwoHUlVOTklORxABEggKBFNUT1AQAg==');

@$core.Deprecated('Use pBListServiceDescriptor instead')
const PBListService$json = {
  '1': 'PBListService',
  '2': [
    {
      '1': 'list_service',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.kk_etcd.PBService',
      '10': 'listService'
    },
  ],
};

/// Descriptor for `PBListService`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pBListServiceDescriptor = $convert.base64Decode(
    'Cg1QQkxpc3RTZXJ2aWNlEjUKDGxpc3Rfc2VydmljZRgBIAMoCzISLmtrX2V0Y2QuUEJTZXJ2aW'
    'NlUgtsaXN0U2VydmljZQ==');
