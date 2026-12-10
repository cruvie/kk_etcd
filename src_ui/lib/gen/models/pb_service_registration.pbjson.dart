// This is a generated file - do not edit.
//
// Generated from models/pb_service_registration.proto.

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

@$core.Deprecated('Use pBServiceTypeDescriptor instead')
const PBServiceType$json = {
  '1': 'PBServiceType',
  '2': [
    {'1': 'UNKNOWN', '2': 0},
    {'1': 'HTTP', '2': 1},
    {'1': 'GRPC', '2': 2},
  ],
};

/// Descriptor for `PBServiceType`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List pBServiceTypeDescriptor = $convert.base64Decode(
    'Cg1QQlNlcnZpY2VUeXBlEgsKB1VOS05PV04QABIICgRIVFRQEAESCAoER1JQQxAC');

@$core.Deprecated('Use pBServiceRegistrationDescriptor instead')
const PBServiceRegistration$json = {
  '1': 'PBServiceRegistration',
  '2': [
    {
      '1': 'service_type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kk_etcd.PBServiceType',
      '10': 'serviceType'
    },
    {'1': 'service_name', '3': 2, '4': 1, '5': 9, '10': 'serviceName'},
    {'1': 'service_addr', '3': 3, '4': 1, '5': 9, '10': 'serviceAddr'},
    {
      '1': 'check_config',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.kk_etcd.PBServiceRegistration.PBCheckConfig',
      '10': 'checkConfig'
    },
  ],
  '3': [PBServiceRegistration_PBCheckConfig$json],
};

@$core.Deprecated('Use pBServiceRegistrationDescriptor instead')
const PBServiceRegistration_PBCheckConfig$json = {
  '1': 'PBCheckConfig',
  '2': [
    {
      '1': 'type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kk_etcd.PBServiceType',
      '10': 'type'
    },
    {
      '1': 'timeout',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Duration',
      '10': 'timeout'
    },
    {
      '1': 'interval',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Duration',
      '10': 'interval'
    },
    {'1': 'addr', '3': 4, '4': 1, '5': 9, '10': 'addr'},
  ],
};

/// Descriptor for `PBServiceRegistration`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pBServiceRegistrationDescriptor = $convert.base64Decode(
    'ChVQQlNlcnZpY2VSZWdpc3RyYXRpb24SOQoMc2VydmljZV90eXBlGAEgASgOMhYua2tfZXRjZC'
    '5QQlNlcnZpY2VUeXBlUgtzZXJ2aWNlVHlwZRIhCgxzZXJ2aWNlX25hbWUYAiABKAlSC3NlcnZp'
    'Y2VOYW1lEiEKDHNlcnZpY2VfYWRkchgDIAEoCVILc2VydmljZUFkZHISTwoMY2hlY2tfY29uZm'
    'lnGAQgASgLMiwua2tfZXRjZC5QQlNlcnZpY2VSZWdpc3RyYXRpb24uUEJDaGVja0NvbmZpZ1IL'
    'Y2hlY2tDb25maWcauwEKDVBCQ2hlY2tDb25maWcSKgoEdHlwZRgBIAEoDjIWLmtrX2V0Y2QuUE'
    'JTZXJ2aWNlVHlwZVIEdHlwZRIzCgd0aW1lb3V0GAIgASgLMhkuZ29vZ2xlLnByb3RvYnVmLkR1'
    'cmF0aW9uUgd0aW1lb3V0EjUKCGludGVydmFsGAMgASgLMhkuZ29vZ2xlLnByb3RvYnVmLkR1cm'
    'F0aW9uUghpbnRlcnZhbBISCgRhZGRyGAQgASgJUgRhZGRy');

@$core.Deprecated('Use pBListServiceRegistrationDescriptor instead')
const PBListServiceRegistration$json = {
  '1': 'PBListServiceRegistration',
  '2': [
    {
      '1': 'list',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.kk_etcd.PBServiceRegistration',
      '10': 'list'
    },
  ],
};

/// Descriptor for `PBListServiceRegistration`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pBListServiceRegistrationDescriptor =
    $convert.base64Decode(
        'ChlQQkxpc3RTZXJ2aWNlUmVnaXN0cmF0aW9uEjIKBGxpc3QYASADKAsyHi5ra19ldGNkLlBCU2'
        'VydmljZVJlZ2lzdHJhdGlvblIEbGlzdA==');
