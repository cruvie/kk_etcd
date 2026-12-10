// This is a generated file - do not edit.
//
// Generated from services/service/service.proto.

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

import 'package:protobuf/well_known_types/google/protobuf/duration.pbjson.dart'
    as $4;

import '../../models/pb_service_kk_etcd.pbjson.dart' as $2;
import '../../models/pb_service_registration.pbjson.dart' as $3;
import 'DeregisterService.pbjson.dart' as $0;
import 'ServiceList.pbjson.dart' as $1;

const $core.Map<$core.String, $core.dynamic> ServiceBase$json = {
  '1': 'Service',
  '2': [
    {
      '1': 'DeregisterService',
      '2': '.kk_etcd.DeregisterService.Input',
      '3': '.kk_etcd.DeregisterService.Output',
      '4': {}
    },
    {
      '1': 'ServiceList',
      '2': '.kk_etcd.ServiceList.Input',
      '3': '.kk_etcd.ServiceList.Output',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use serviceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    ServiceBase$messageJson = {
  '.kk_etcd.DeregisterService.Input': $0.DeregisterService_Input$json,
  '.kk_etcd.PBService': $2.PBService$json,
  '.kk_etcd.PBServiceRegistration': $3.PBServiceRegistration$json,
  '.kk_etcd.PBServiceRegistration.PBCheckConfig':
      $3.PBServiceRegistration_PBCheckConfig$json,
  '.google.protobuf.Duration': $4.Duration$json,
  '.kk_etcd.DeregisterService.Output': $0.DeregisterService_Output$json,
  '.kk_etcd.ServiceList.Input': $1.ServiceList_Input$json,
  '.kk_etcd.ServiceList.Output': $1.ServiceList_Output$json,
  '.kk_etcd.PBListService': $2.PBListService$json,
};

/// Descriptor for `Service`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List serviceDescriptor = $convert.base64Decode(
    'CgdTZXJ2aWNlEl8KEURlcmVnaXN0ZXJTZXJ2aWNlEiAua2tfZXRjZC5EZXJlZ2lzdGVyU2Vydm'
    'ljZS5JbnB1dBohLmtrX2V0Y2QuRGVyZWdpc3RlclNlcnZpY2UuT3V0cHV0IgWKph0BARJNCgtT'
    'ZXJ2aWNlTGlzdBIaLmtrX2V0Y2QuU2VydmljZUxpc3QuSW5wdXQaGy5ra19ldGNkLlNlcnZpY2'
    'VMaXN0Lk91dHB1dCIFiqYdAQE=');
