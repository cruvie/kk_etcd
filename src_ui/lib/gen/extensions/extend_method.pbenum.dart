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

class InterceptorType extends $pb.ProtobufEnum {
  static const InterceptorType INTERCEPTOR_TYPE_UNSPECIFIED = InterceptorType._(
      0, _omitEnumNames ? '' : 'INTERCEPTOR_TYPE_UNSPECIFIED');

  /// Authentication interceptor.
  static const InterceptorType INTERCEPTOR_TYPE_AUTH =
      InterceptorType._(1, _omitEnumNames ? '' : 'INTERCEPTOR_TYPE_AUTH');

  /// Internal-only interceptor.
  static const InterceptorType INTERCEPTOR_TYPE_INTERNAL_ONLY =
      InterceptorType._(
          2, _omitEnumNames ? '' : 'INTERCEPTOR_TYPE_INTERNAL_ONLY');

  static const $core.List<InterceptorType> values = <InterceptorType>[
    INTERCEPTOR_TYPE_UNSPECIFIED,
    INTERCEPTOR_TYPE_AUTH,
    INTERCEPTOR_TYPE_INTERNAL_ONLY,
  ];

  static final $core.List<InterceptorType?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static InterceptorType? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const InterceptorType._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
