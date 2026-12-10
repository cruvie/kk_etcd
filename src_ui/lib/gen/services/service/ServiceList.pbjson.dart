// This is a generated file - do not edit.
//
// Generated from services/service/ServiceList.proto.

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

@$core.Deprecated('Use serviceListDescriptor instead')
const ServiceList$json = {
  '1': 'ServiceList',
  '3': [ServiceList_Input$json, ServiceList_Output$json],
};

@$core.Deprecated('Use serviceListDescriptor instead')
const ServiceList_Input$json = {
  '1': 'Input',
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
  ],
  '11': 2,
};

@$core.Deprecated('Use serviceListDescriptor instead')
const ServiceList_Output$json = {
  '1': 'Output',
  '2': [
    {
      '1': 'service_list',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kk_etcd.PBListService',
      '10': 'serviceList'
    },
  ],
  '11': 2,
};

/// Descriptor for `ServiceList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List serviceListDescriptor = $convert.base64Decode(
    'CgtTZXJ2aWNlTGlzdBpnCgVJbnB1dBI5CgxzZXJ2aWNlX3R5cGUYASABKA4yFi5ra19ldGNkLl'
    'BCU2VydmljZVR5cGVSC3NlcnZpY2VUeXBlEiEKDHNlcnZpY2VfbmFtZRgCIAEoCVILc2Vydmlj'
    'ZU5hbWVYAhpFCgZPdXRwdXQSOQoMc2VydmljZV9saXN0GAEgASgLMhYua2tfZXRjZC5QQkxpc3'
    'RTZXJ2aWNlUgtzZXJ2aWNlTGlzdFgC');
