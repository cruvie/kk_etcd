// This is a generated file - do not edit.
//
// Generated from extensions/extend_method.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'extend_method.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'extend_method.pbenum.dart';

class Extend_method {
  static final interceptorList = $pb.Extension<InterceptorType>.repeated(
      _omitMessageNames ? '' : 'google.protobuf.MethodOptions',
      _omitFieldNames ? '' : 'interceptorList',
      60001,
      $pb.PbFieldType.KE,
      check: $pb.getCheckFunction($pb.PbFieldType.KE),
      valueOf: InterceptorType.valueOf,
      enumValues: InterceptorType.values);
  static final apiName = $pb.Extension<$core.String>(
      _omitMessageNames ? '' : 'google.protobuf.MethodOptions',
      _omitFieldNames ? '' : 'apiName',
      60002,
      $pb.PbFieldType.OS);
  static void registerAllExtensions($pb.ExtensionRegistry registry) {
    registry.add(interceptorList);
    registry.add(apiName);
  }
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
