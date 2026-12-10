// This is a generated file - do not edit.
//
// Generated from services/user/MyInfo.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class MyInfo_Input extends $pb.GeneratedMessage {
  factory MyInfo_Input() => MyInfo_Input._();

  MyInfo_Input._();

  factory MyInfo_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MyInfo_Input()..mergeFromBuffer(data, registry);
  factory MyInfo_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MyInfo_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MyInfo.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: MyInfo_Input.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MyInfo_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MyInfo_Input copyWith(void Function(MyInfo_Input) updates) =>
      super.copyWith((message) => updates(message as MyInfo_Input))
          as MyInfo_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MyInfo_Input() / MyInfo_Input.new instead')
  static MyInfo_Input create() => MyInfo_Input._();
  static $pb.GeneratedMessage $_createMessage() => MyInfo_Input._();
  @$core.override
  MyInfo_Input createEmptyInstance() => MyInfo_Input._();
  @$core.pragma('dart2js:noInline')
  static MyInfo_Input getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MyInfo_Input>(
          MyInfo_Input.$_createMessage);
  static MyInfo_Input? _defaultInstance;
}

class MyInfo_Output extends $pb.GeneratedMessage {
  factory MyInfo_Output({
    $core.String? userName,
    $core.Iterable<$core.String>? roles,
  }) {
    final result = MyInfo_Output._();
    if (userName != null) result.userName = userName;
    if (roles != null) result.roles.addAll(roles);
    return result;
  }

  MyInfo_Output._();

  factory MyInfo_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MyInfo_Output()..mergeFromBuffer(data, registry);
  factory MyInfo_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MyInfo_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MyInfo.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: MyInfo_Output.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'userName')
    ..pPS(4, _omitFieldNames ? '' : 'roles')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MyInfo_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MyInfo_Output copyWith(void Function(MyInfo_Output) updates) =>
      super.copyWith((message) => updates(message as MyInfo_Output))
          as MyInfo_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MyInfo_Output() / MyInfo_Output.new instead')
  static MyInfo_Output create() => MyInfo_Output._();
  static $pb.GeneratedMessage $_createMessage() => MyInfo_Output._();
  @$core.override
  MyInfo_Output createEmptyInstance() => MyInfo_Output._();
  @$core.pragma('dart2js:noInline')
  static MyInfo_Output getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<MyInfo_Output>(
          MyInfo_Output.$_createMessage);
  static MyInfo_Output? _defaultInstance;

  @$pb.TagNumber(2)
  $core.String get userName => $_getSZ(0);
  @$pb.TagNumber(2)
  set userName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(2)
  $core.bool hasUserName() => $_has(0);
  @$pb.TagNumber(2)
  void clearUserName() => $_clearField(2);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get roles => $_getList(1);
}

/// get my info
class MyInfo extends $pb.GeneratedMessage {
  factory MyInfo() => MyInfo._();

  MyInfo._();

  factory MyInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MyInfo()..mergeFromBuffer(data, registry);
  factory MyInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      MyInfo()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'MyInfo',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: MyInfo.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MyInfo clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  MyInfo copyWith(void Function(MyInfo) updates) =>
      super.copyWith((message) => updates(message as MyInfo)) as MyInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use MyInfo() / MyInfo.new instead')
  static MyInfo create() => MyInfo._();
  static $pb.GeneratedMessage $_createMessage() => MyInfo._();
  @$core.override
  MyInfo createEmptyInstance() => MyInfo._();
  @$core.pragma('dart2js:noInline')
  static MyInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<MyInfo>(MyInfo.$_createMessage);
  static MyInfo? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
