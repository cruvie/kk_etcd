// This is a generated file - do not edit.
//
// Generated from services/backup/AllKVsBackup.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class AllKVsBackup_Input extends $pb.GeneratedMessage {
  factory AllKVsBackup_Input() => AllKVsBackup_Input._();

  AllKVsBackup_Input._();

  factory AllKVsBackup_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AllKVsBackup_Input()..mergeFromBuffer(data, registry);
  factory AllKVsBackup_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AllKVsBackup_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AllKVsBackup.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: AllKVsBackup_Input.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllKVsBackup_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllKVsBackup_Input copyWith(void Function(AllKVsBackup_Input) updates) =>
      super.copyWith((message) => updates(message as AllKVsBackup_Input))
          as AllKVsBackup_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AllKVsBackup_Input() / AllKVsBackup_Input.new instead')
  static AllKVsBackup_Input create() => AllKVsBackup_Input._();
  static $pb.GeneratedMessage $_createMessage() => AllKVsBackup_Input._();
  @$core.override
  AllKVsBackup_Input createEmptyInstance() => AllKVsBackup_Input._();
  @$core.pragma('dart2js:noInline')
  static AllKVsBackup_Input getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AllKVsBackup_Input>(
          AllKVsBackup_Input.$_createMessage);
  static AllKVsBackup_Input? _defaultInstance;
}

class AllKVsBackup_Output extends $pb.GeneratedMessage {
  factory AllKVsBackup_Output({
    $core.String? name,
    $core.List<$core.int>? file,
  }) {
    final result = AllKVsBackup_Output._();
    if (name != null) result.name = name;
    if (file != null) result.file = file;
    return result;
  }

  AllKVsBackup_Output._();

  factory AllKVsBackup_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AllKVsBackup_Output()..mergeFromBuffer(data, registry);
  factory AllKVsBackup_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AllKVsBackup_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AllKVsBackup.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: AllKVsBackup_Output.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'name')
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'file', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllKVsBackup_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllKVsBackup_Output copyWith(void Function(AllKVsBackup_Output) updates) =>
      super.copyWith((message) => updates(message as AllKVsBackup_Output))
          as AllKVsBackup_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use AllKVsBackup_Output() / AllKVsBackup_Output.new instead')
  static AllKVsBackup_Output create() => AllKVsBackup_Output._();
  static $pb.GeneratedMessage $_createMessage() => AllKVsBackup_Output._();
  @$core.override
  AllKVsBackup_Output createEmptyInstance() => AllKVsBackup_Output._();
  @$core.pragma('dart2js:noInline')
  static AllKVsBackup_Output getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AllKVsBackup_Output>(
          AllKVsBackup_Output.$_createMessage);
  static AllKVsBackup_Output? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get name => $_getSZ(0);
  @$pb.TagNumber(1)
  set name($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasName() => $_has(0);
  @$pb.TagNumber(1)
  void clearName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.List<$core.int> get file => $_getN(1);
  @$pb.TagNumber(2)
  set file($core.List<$core.int> value) => $_setBytes(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFile() => $_has(1);
  @$pb.TagNumber(2)
  void clearFile() => $_clearField(2);
}

/// all kvs backup
class AllKVsBackup extends $pb.GeneratedMessage {
  factory AllKVsBackup() => AllKVsBackup._();

  AllKVsBackup._();

  factory AllKVsBackup.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AllKVsBackup()..mergeFromBuffer(data, registry);
  factory AllKVsBackup.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AllKVsBackup()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AllKVsBackup',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: AllKVsBackup.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllKVsBackup clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllKVsBackup copyWith(void Function(AllKVsBackup) updates) =>
      super.copyWith((message) => updates(message as AllKVsBackup))
          as AllKVsBackup;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AllKVsBackup() / AllKVsBackup.new instead')
  static AllKVsBackup create() => AllKVsBackup._();
  static $pb.GeneratedMessage $_createMessage() => AllKVsBackup._();
  @$core.override
  AllKVsBackup createEmptyInstance() => AllKVsBackup._();
  @$core.pragma('dart2js:noInline')
  static AllKVsBackup getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AllKVsBackup>(
          AllKVsBackup.$_createMessage);
  static AllKVsBackup? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
