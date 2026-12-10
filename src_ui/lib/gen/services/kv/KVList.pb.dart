// This is a generated file - do not edit.
//
// Generated from services/kv/KVList.proto.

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

class KVList_Input extends $pb.GeneratedMessage {
  factory KVList_Input({
    $core.String? prefix,
  }) {
    final result = KVList_Input._();
    if (prefix != null) result.prefix = prefix;
    return result;
  }

  KVList_Input._();

  factory KVList_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVList_Input()..mergeFromBuffer(data, registry);
  factory KVList_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVList_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KVList.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: KVList_Input.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'prefix')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVList_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVList_Input copyWith(void Function(KVList_Input) updates) =>
      super.copyWith((message) => updates(message as KVList_Input))
          as KVList_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KVList_Input() / KVList_Input.new instead')
  static KVList_Input create() => KVList_Input._();
  static $pb.GeneratedMessage $_createMessage() => KVList_Input._();
  @$core.override
  KVList_Input createEmptyInstance() => KVList_Input._();
  @$core.pragma('dart2js:noInline')
  static KVList_Input getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<KVList_Input>(
          KVList_Input.$_createMessage);
  static KVList_Input? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get prefix => $_getSZ(0);
  @$pb.TagNumber(1)
  set prefix($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPrefix() => $_has(0);
  @$pb.TagNumber(1)
  void clearPrefix() => $_clearField(1);
}

class KVList_Output extends $pb.GeneratedMessage {
  factory KVList_Output({
    $0.PBListKV? kvList,
  }) {
    final result = KVList_Output._();
    if (kvList != null) result.kvList = kvList;
    return result;
  }

  KVList_Output._();

  factory KVList_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVList_Output()..mergeFromBuffer(data, registry);
  factory KVList_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVList_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KVList.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: KVList_Output.$_createMessage)
    ..aOM<$0.PBListKV>(1, _omitFieldNames ? '' : 'kvList',
        subBuilder: $0.PBListKV.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVList_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVList_Output copyWith(void Function(KVList_Output) updates) =>
      super.copyWith((message) => updates(message as KVList_Output))
          as KVList_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KVList_Output() / KVList_Output.new instead')
  static KVList_Output create() => KVList_Output._();
  static $pb.GeneratedMessage $_createMessage() => KVList_Output._();
  @$core.override
  KVList_Output createEmptyInstance() => KVList_Output._();
  @$core.pragma('dart2js:noInline')
  static KVList_Output getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<KVList_Output>(
          KVList_Output.$_createMessage);
  static KVList_Output? _defaultInstance;

  @$pb.TagNumber(1)
  $0.PBListKV get kvList => $_getN(0);
  @$pb.TagNumber(1)
  set kvList($0.PBListKV value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKvList() => $_has(0);
  @$pb.TagNumber(1)
  void clearKvList() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.PBListKV ensureKvList() => $_ensure(0);
}

/// list kv
class KVList extends $pb.GeneratedMessage {
  factory KVList() => KVList._();

  KVList._();

  factory KVList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVList()..mergeFromBuffer(data, registry);
  factory KVList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      KVList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KVList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: KVList.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KVList copyWith(void Function(KVList) updates) =>
      super.copyWith((message) => updates(message as KVList)) as KVList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use KVList() / KVList.new instead')
  static KVList create() => KVList._();
  static $pb.GeneratedMessage $_createMessage() => KVList._();
  @$core.override
  KVList createEmptyInstance() => KVList._();
  @$core.pragma('dart2js:noInline')
  static KVList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<KVList>(KVList.$_createMessage);
  static KVList? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
