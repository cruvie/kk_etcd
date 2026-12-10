// This is a generated file - do not edit.
//
// Generated from services/kv/KVDel.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class KVDel_Input extends $pb.GeneratedMessage {
  factory KVDel_Input({
    $core.String? key,
  }) {
    final result = KVDel_Input._();
    if (key != null) result.key = key;
    return result;
  }

  KVDel_Input._();

  factory KVDel_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVDel_Input()..mergeFromBuffer(data, registry);
  factory KVDel_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVDel_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KVDel.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: KVDel_Input.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVDel_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVDel_Input copyWith(void Function(KVDel_Input) updates) =>
      super.copyWith((message) => updates(message as KVDel_Input))
          as KVDel_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KVDel_Input() / KVDel_Input.new instead')
  static KVDel_Input create() => KVDel_Input._();
  static $pb.GeneratedMessage $_createMessage() => KVDel_Input._();
  @$core.override
  KVDel_Input createEmptyInstance() => KVDel_Input._();
  @$core.pragma('dart2js:noInline')
  static KVDel_Input getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<KVDel_Input>(
          KVDel_Input.$_createMessage);
  static KVDel_Input? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);
}

class KVDel_Output extends $pb.GeneratedMessage {
  factory KVDel_Output() => KVDel_Output._();

  KVDel_Output._();

  factory KVDel_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVDel_Output()..mergeFromBuffer(data, registry);
  factory KVDel_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVDel_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KVDel.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: KVDel_Output.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVDel_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVDel_Output copyWith(void Function(KVDel_Output) updates) =>
      super.copyWith((message) => updates(message as KVDel_Output))
          as KVDel_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KVDel_Output() / KVDel_Output.new instead')
  static KVDel_Output create() => KVDel_Output._();
  static $pb.GeneratedMessage $_createMessage() => KVDel_Output._();
  @$core.override
  KVDel_Output createEmptyInstance() => KVDel_Output._();
  @$core.pragma('dart2js:noInline')
  static KVDel_Output getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<KVDel_Output>(
          KVDel_Output.$_createMessage);
  static KVDel_Output? _defaultInstance;
}

/// del kv
class KVDel extends $pb.GeneratedMessage {
  factory KVDel() => KVDel._();

  KVDel._();

  factory KVDel.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVDel()..mergeFromBuffer(data, registry);
  factory KVDel.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVDel()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KVDel',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: KVDel.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVDel clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVDel copyWith(void Function(KVDel) updates) =>
      super.copyWith((message) => updates(message as KVDel)) as KVDel;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KVDel() / KVDel.new instead')
  static KVDel create() => KVDel._();
  static $pb.GeneratedMessage $_createMessage() => KVDel._();
  @$core.override
  KVDel createEmptyInstance() => KVDel._();
  @$core.pragma('dart2js:noInline')
  static KVDel getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<KVDel>(KVDel.$_createMessage);
  static KVDel? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
