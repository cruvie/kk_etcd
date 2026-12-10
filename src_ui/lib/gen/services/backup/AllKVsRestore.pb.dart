// This is a generated file - do not edit.
//
// Generated from services/backup/AllKVsRestore.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class AllKVsRestore_Input extends $pb.GeneratedMessage {
  factory AllKVsRestore_Input({
    $core.List<$core.int>? file,
  }) {
    final result = AllKVsRestore_Input._();
    if (file != null) result.file = file;
    return result;
  }

  AllKVsRestore_Input._();

  factory AllKVsRestore_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AllKVsRestore_Input()..mergeFromBuffer(data, registry);
  factory AllKVsRestore_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AllKVsRestore_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AllKVsRestore.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: AllKVsRestore_Input.$_createMessage)
    ..a<$core.List<$core.int>>(
        2, _omitFieldNames ? '' : 'file', $pb.PbFieldType.OY)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllKVsRestore_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllKVsRestore_Input copyWith(void Function(AllKVsRestore_Input) updates) =>
      super.copyWith((message) => updates(message as AllKVsRestore_Input))
          as AllKVsRestore_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core
      .Deprecated('Use AllKVsRestore_Input() / AllKVsRestore_Input.new instead')
  static AllKVsRestore_Input create() => AllKVsRestore_Input._();
  static $pb.GeneratedMessage $_createMessage() => AllKVsRestore_Input._();
  @$core.override
  AllKVsRestore_Input createEmptyInstance() => AllKVsRestore_Input._();
  @$core.pragma('dart2js:noInline')
  static AllKVsRestore_Input getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AllKVsRestore_Input>(
          AllKVsRestore_Input.$_createMessage);
  static AllKVsRestore_Input? _defaultInstance;

  @$pb.TagNumber(2)
  $core.List<$core.int> get file => $_getN(0);
  @$pb.TagNumber(2)
  set file($core.List<$core.int> value) => $_setBytes(0, value);
  @$pb.TagNumber(2)
  $core.bool hasFile() => $_has(0);
  @$pb.TagNumber(2)
  void clearFile() => $_clearField(2);
}

class AllKVsRestore_Output extends $pb.GeneratedMessage {
  factory AllKVsRestore_Output() => AllKVsRestore_Output._();

  AllKVsRestore_Output._();

  factory AllKVsRestore_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AllKVsRestore_Output()..mergeFromBuffer(data, registry);
  factory AllKVsRestore_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AllKVsRestore_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AllKVsRestore.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: AllKVsRestore_Output.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllKVsRestore_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllKVsRestore_Output copyWith(void Function(AllKVsRestore_Output) updates) =>
      super.copyWith((message) => updates(message as AllKVsRestore_Output))
          as AllKVsRestore_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated(
      'Use AllKVsRestore_Output() / AllKVsRestore_Output.new instead')
  static AllKVsRestore_Output create() => AllKVsRestore_Output._();
  static $pb.GeneratedMessage $_createMessage() => AllKVsRestore_Output._();
  @$core.override
  AllKVsRestore_Output createEmptyInstance() => AllKVsRestore_Output._();
  @$core.pragma('dart2js:noInline')
  static AllKVsRestore_Output getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AllKVsRestore_Output>(
          AllKVsRestore_Output.$_createMessage);
  static AllKVsRestore_Output? _defaultInstance;
}

/// all kvs restore
class AllKVsRestore extends $pb.GeneratedMessage {
  factory AllKVsRestore() => AllKVsRestore._();

  AllKVsRestore._();

  factory AllKVsRestore.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AllKVsRestore()..mergeFromBuffer(data, registry);
  factory AllKVsRestore.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      AllKVsRestore()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AllKVsRestore',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: AllKVsRestore.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllKVsRestore clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AllKVsRestore copyWith(void Function(AllKVsRestore) updates) =>
      super.copyWith((message) => updates(message as AllKVsRestore))
          as AllKVsRestore;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use AllKVsRestore() / AllKVsRestore.new instead')
  static AllKVsRestore create() => AllKVsRestore._();
  static $pb.GeneratedMessage $_createMessage() => AllKVsRestore._();
  @$core.override
  AllKVsRestore createEmptyInstance() => AllKVsRestore._();
  @$core.pragma('dart2js:noInline')
  static AllKVsRestore getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<AllKVsRestore>(
          AllKVsRestore.$_createMessage);
  static AllKVsRestore? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
