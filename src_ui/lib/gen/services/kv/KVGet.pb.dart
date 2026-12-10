// This is a generated file - do not edit.
//
// Generated from services/kv/KVGet.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../models/pb_kv_kk_etcd.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class KVGet_Input extends $pb.GeneratedMessage {
  factory KVGet_Input({
    $core.String? key,
  }) {
    final result = KVGet_Input._();
    if (key != null) result.key = key;
    return result;
  }

  KVGet_Input._();

  factory KVGet_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVGet_Input()..mergeFromBuffer(data, registry);
  factory KVGet_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVGet_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KVGet.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: KVGet_Input.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVGet_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVGet_Input copyWith(void Function(KVGet_Input) updates) =>
      super.copyWith((message) => updates(message as KVGet_Input))
          as KVGet_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KVGet_Input() / KVGet_Input.new instead')
  static KVGet_Input create() => KVGet_Input._();
  static $pb.GeneratedMessage $_createMessage() => KVGet_Input._();
  @$core.override
  KVGet_Input createEmptyInstance() => KVGet_Input._();
  @$core.pragma('dart2js:noInline')
  static KVGet_Input getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<KVGet_Input>(
          KVGet_Input.$_createMessage);
  static KVGet_Input? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);
}

class KVGet_Output extends $pb.GeneratedMessage {
  factory KVGet_Output({
    $0.PBKV? kv,
  }) {
    final result = KVGet_Output._();
    if (kv != null) result.kv = kv;
    return result;
  }

  KVGet_Output._();

  factory KVGet_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVGet_Output()..mergeFromBuffer(data, registry);
  factory KVGet_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVGet_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KVGet.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: KVGet_Output.$_createMessage)
    ..aOM<$0.PBKV>(1, _omitFieldNames ? '' : 'kv',
        subBuilder: $0.PBKV.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVGet_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVGet_Output copyWith(void Function(KVGet_Output) updates) =>
      super.copyWith((message) => updates(message as KVGet_Output))
          as KVGet_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KVGet_Output() / KVGet_Output.new instead')
  static KVGet_Output create() => KVGet_Output._();
  static $pb.GeneratedMessage $_createMessage() => KVGet_Output._();
  @$core.override
  KVGet_Output createEmptyInstance() => KVGet_Output._();
  @$core.pragma('dart2js:noInline')
  static KVGet_Output getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<KVGet_Output>(
          KVGet_Output.$_createMessage);
  static KVGet_Output? _defaultInstance;

  @$pb.TagNumber(1)
  $0.PBKV get kv => $_getN(0);
  @$pb.TagNumber(1)
  set kv($0.PBKV value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKv() => $_has(0);
  @$pb.TagNumber(1)
  void clearKv() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.PBKV ensureKv() => $_ensure(0);
}

/// get kv
class KVGet extends $pb.GeneratedMessage {
  factory KVGet() => KVGet._();

  KVGet._();

  factory KVGet.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVGet()..mergeFromBuffer(data, registry);
  factory KVGet.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVGet()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KVGet',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: KVGet.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVGet clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVGet copyWith(void Function(KVGet) updates) =>
      super.copyWith((message) => updates(message as KVGet)) as KVGet;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KVGet() / KVGet.new instead')
  static KVGet create() => KVGet._();
  static $pb.GeneratedMessage $_createMessage() => KVGet._();
  @$core.override
  KVGet createEmptyInstance() => KVGet._();
  @$core.pragma('dart2js:noInline')
  static KVGet getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<KVGet>(KVGet.$_createMessage);
  static KVGet? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
