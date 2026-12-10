// This is a generated file - do not edit.
//
// Generated from services/role/RoleAdd.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class RoleAdd_Input extends $pb.GeneratedMessage {
  factory RoleAdd_Input({
    $core.String? name,
  }) {
    final result = RoleAdd_Input._();
    if (name != null) result.name = name;
    return result;
  }

  RoleAdd_Input._();

  factory RoleAdd_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RoleAdd_Input()..mergeFromBuffer(data, registry);
  factory RoleAdd_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RoleAdd_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoleAdd.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: RoleAdd_Input.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoleAdd_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoleAdd_Input copyWith(void Function(RoleAdd_Input) updates) =>
      super.copyWith((message) => updates(message as RoleAdd_Input))
          as RoleAdd_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RoleAdd_Input() / RoleAdd_Input.new instead')
  static RoleAdd_Input create() => RoleAdd_Input._();
  static $pb.GeneratedMessage $_createMessage() => RoleAdd_Input._();
  @$core.override
  RoleAdd_Input createEmptyInstance() => RoleAdd_Input._();
  @$core.pragma('dart2js:noInline')
  static RoleAdd_Input getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RoleAdd_Input>(
          RoleAdd_Input.$_createMessage);
  static RoleAdd_Input? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);
}

class RoleAdd_Output extends $pb.GeneratedMessage {
  factory RoleAdd_Output() => RoleAdd_Output._();

  RoleAdd_Output._();

  factory RoleAdd_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RoleAdd_Output()..mergeFromBuffer(data, registry);
  factory RoleAdd_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RoleAdd_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoleAdd.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: RoleAdd_Output.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoleAdd_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoleAdd_Output copyWith(void Function(RoleAdd_Output) updates) =>
      super.copyWith((message) => updates(message as RoleAdd_Output))
          as RoleAdd_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RoleAdd_Output() / RoleAdd_Output.new instead')
  static RoleAdd_Output create() => RoleAdd_Output._();
  static $pb.GeneratedMessage $_createMessage() => RoleAdd_Output._();
  @$core.override
  RoleAdd_Output createEmptyInstance() => RoleAdd_Output._();
  @$core.pragma('dart2js:noInline')
  static RoleAdd_Output getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RoleAdd_Output>(
          RoleAdd_Output.$_createMessage);
  static RoleAdd_Output? _defaultInstance;
}

/// add role
class RoleAdd extends $pb.GeneratedMessage {
  factory RoleAdd() => RoleAdd._();

  RoleAdd._();

  factory RoleAdd.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RoleAdd()..mergeFromBuffer(data, registry);
  factory RoleAdd.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RoleAdd()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoleAdd',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: RoleAdd.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoleAdd clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoleAdd copyWith(void Function(RoleAdd) updates) =>
      super.copyWith((message) => updates(message as RoleAdd)) as RoleAdd;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RoleAdd() / RoleAdd.new instead')
  static RoleAdd create() => RoleAdd._();
  static $pb.GeneratedMessage $_createMessage() => RoleAdd._();
  @$core.override
  RoleAdd createEmptyInstance() => RoleAdd._();
  @$core.pragma('dart2js:noInline')
  static RoleAdd getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RoleAdd>(RoleAdd.$_createMessage);
  static RoleAdd? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
