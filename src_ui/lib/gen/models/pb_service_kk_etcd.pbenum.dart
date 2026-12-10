// This is a generated file - do not edit.
//
// Generated from models/pb_service_kk_etcd.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class PBService_ServiceStatus extends $pb.ProtobufEnum {
  static const PBService_ServiceStatus UNKNOWN =
      PBService_ServiceStatus._(0, _omitEnumNames ? '' : 'UNKNOWN');
  static const PBService_ServiceStatus RUNNING =
      PBService_ServiceStatus._(1, _omitEnumNames ? '' : 'RUNNING');
  static const PBService_ServiceStatus STOP =
      PBService_ServiceStatus._(2, _omitEnumNames ? '' : 'STOP');

  static const $core.List<PBService_ServiceStatus> values =
      <PBService_ServiceStatus>[
    UNKNOWN,
    RUNNING,
    STOP,
  ];

  static final $core.List<PBService_ServiceStatus?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static PBService_ServiceStatus? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PBService_ServiceStatus._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
