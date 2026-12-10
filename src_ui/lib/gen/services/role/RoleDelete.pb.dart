// This is a generated file - do not edit.
//
// Generated from services/role/RoleDelete.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class RoleDelete_Input extends $pb.GeneratedMessage {
  factory RoleDelete_Input({
    $core.String? name,
  }) {
    final result = RoleDelete_Input._();
    if (name != null) result.name = name;
    return result;
  }

  RoleDelete_Input._();

  factory RoleDelete_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RoleDelete_Input()..mergeFromBuffer(data, registry);
  factory RoleDelete_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RoleDelete_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoleDelete.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: RoleDelete_Input.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoleDelete_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoleDelete_Input copyWith(void Function(RoleDelete_Input) updates) =>
      super.copyWith((message) => updates(message as RoleDelete_Input))
          as RoleDelete_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RoleDelete_Input() / RoleDelete_Input.new instead')
  static RoleDelete_Input create() => RoleDelete_Input._();
  static $pb.GeneratedMessage $_createMessage() => RoleDelete_Input._();
  @$core.override
  RoleDelete_Input createEmptyInstance() => RoleDelete_Input._();
  @$core.pragma('dart2js:noInline')
  static RoleDelete_Input getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RoleDelete_Input>(
          RoleDelete_Input.$_createMessage);
  static RoleDelete_Input? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);
}

class RoleDelete_Output extends $pb.GeneratedMessage {
  factory RoleDelete_Output() => RoleDelete_Output._();

  RoleDelete_Output._();

  factory RoleDelete_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RoleDelete_Output()..mergeFromBuffer(data, registry);
  factory RoleDelete_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RoleDelete_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoleDelete.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: RoleDelete_Output.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoleDelete_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoleDelete_Output copyWith(void Function(RoleDelete_Output) updates) =>
      super.copyWith((message) => updates(message as RoleDelete_Output))
          as RoleDelete_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RoleDelete_Output() / RoleDelete_Output.new instead')
  static RoleDelete_Output create() => RoleDelete_Output._();
  static $pb.GeneratedMessage $_createMessage() => RoleDelete_Output._();
  @$core.override
  RoleDelete_Output createEmptyInstance() => RoleDelete_Output._();
  @$core.pragma('dart2js:noInline')
  static RoleDelete_Output getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<RoleDelete_Output>(
          RoleDelete_Output.$_createMessage);
  static RoleDelete_Output? _defaultInstance;
}

/// delete role
class RoleDelete extends $pb.GeneratedMessage {
  factory RoleDelete() => RoleDelete._();

  RoleDelete._();

  factory RoleDelete.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RoleDelete()..mergeFromBuffer(data, registry);
  factory RoleDelete.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      RoleDelete()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoleDelete',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: RoleDelete.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoleDelete clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoleDelete copyWith(void Function(RoleDelete) updates) =>
      super.copyWith((message) => updates(message as RoleDelete)) as RoleDelete;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use RoleDelete() / RoleDelete.new instead')
  static RoleDelete create() => RoleDelete._();
  static $pb.GeneratedMessage $_createMessage() => RoleDelete._();
  @$core.override
  RoleDelete createEmptyInstance() => RoleDelete._();
  @$core.pragma('dart2js:noInline')
  static RoleDelete getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RoleDelete>(RoleDelete.$_createMessage);
  static RoleDelete? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
