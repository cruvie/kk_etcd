// This is a generated file - do not edit.
//
// Generated from services/backup/SnapshotInfo.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class SnapshotInfo_Input extends $pb.GeneratedMessage {
  factory SnapshotInfo_Input({
    $core.List<$core.int>? file,
  }) {
    final result = SnapshotInfo_Input._();
    if (file != null) result.file = file;
    return result;
  }

  SnapshotInfo_Input._();

  factory SnapshotInfo_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotInfo_Input()..mergeFromBuffer(data, registry);
  factory SnapshotInfo_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotInfo_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SnapshotInfo.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: SnapshotInfo_Input.$_createMessage)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'file', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotInfo_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotInfo_Input copyWith(void Function(SnapshotInfo_Input) updates) =>
      super.copyWith((message) => updates(message as SnapshotInfo_Input))
          as SnapshotInfo_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SnapshotInfo_Input() / SnapshotInfo_Input.new instead')
  static SnapshotInfo_Input create() => SnapshotInfo_Input._();
  static $pb.GeneratedMessage $_createMessage() => SnapshotInfo_Input._();
  @$core.override
  SnapshotInfo_Input createEmptyInstance() => SnapshotInfo_Input._();
  @$core.pragma('dart2js:noInline')
  static SnapshotInfo_Input getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SnapshotInfo_Input>(
          SnapshotInfo_Input.$_createMessage);
  static SnapshotInfo_Input? _defaultInstance;

  @$pb.TagNumber(2)
  $core.List<$core.int> get file => $_getN(0);
  @$pb.TagNumber(2)
  set file($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(2)
  $core.bool hasFile() => $_has(0);
  @$pb.TagNumber(2)
  void clearFile() => $_clearField(2);
}

class SnapshotInfo_Output extends $pb.GeneratedMessage {
  factory SnapshotInfo_Output({
    $core.String? info,
  }) {
    final result = SnapshotInfo_Output._();
    if (info != null) result.info = info;
    return result;
  }

  SnapshotInfo_Output._();

  factory SnapshotInfo_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotInfo_Output()..mergeFromBuffer(data, registry);
  factory SnapshotInfo_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotInfo_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SnapshotInfo.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: SnapshotInfo_Output.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'info')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotInfo_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotInfo_Output copyWith(void Function(SnapshotInfo_Output) updates) =>
      super.copyWith((message) => updates(message as SnapshotInfo_Output))
          as SnapshotInfo_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use SnapshotInfo_Output() / SnapshotInfo_Output.new instead')
  static SnapshotInfo_Output create() => SnapshotInfo_Output._();
  static $pb.GeneratedMessage $_createMessage() => SnapshotInfo_Output._();
  @$core.override
  SnapshotInfo_Output createEmptyInstance() => SnapshotInfo_Output._();
  @$core.pragma('dart2js:noInline')
  static SnapshotInfo_Output getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SnapshotInfo_Output>(
          SnapshotInfo_Output.$_createMessage);
  static SnapshotInfo_Output? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get info => $_getSZ(0);
  @$pb.TagNumber(1)
  set info($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
}

/// snapshot info
class SnapshotInfo extends $pb.GeneratedMessage {
  factory SnapshotInfo() => SnapshotInfo._();

  SnapshotInfo._();

  factory SnapshotInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotInfo()..mergeFromBuffer(data, registry);
  factory SnapshotInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      SnapshotInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SnapshotInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: SnapshotInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SnapshotInfo copyWith(void Function(SnapshotInfo) updates) =>
      super.copyWith((message) => updates(message as SnapshotInfo))
          as SnapshotInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use SnapshotInfo() / SnapshotInfo.new instead')
  static SnapshotInfo create() => SnapshotInfo._();
  static $pb.GeneratedMessage $_createMessage() => SnapshotInfo._();
  @$core.override
  SnapshotInfo createEmptyInstance() => SnapshotInfo._();
  @$core.pragma('dart2js:noInline')
  static SnapshotInfo getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SnapshotInfo>(
          SnapshotInfo.$_createMessage);
  static SnapshotInfo? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
