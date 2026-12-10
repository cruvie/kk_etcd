// This is a generated file - do not edit.
//
// Generated from services/user/GetUser.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../models/pb_user_kk_etcd.pb.dart' as $0;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class GetUser_Input extends $pb.GeneratedMessage {
  factory GetUser_Input({
    $core.String? userName,
  }) {
    final result = GetUser_Input._();
    if (userName != null) result.userName = userName;
    return result;
  }

  GetUser_Input._();

  factory GetUser_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUser_Input()..mergeFromBuffer(data, registry);
  factory GetUser_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUser_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUser.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: GetUser_Input.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUser_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUser_Input copyWith(void Function(GetUser_Input) updates) =>
      super.copyWith((message) => updates(message as GetUser_Input))
          as GetUser_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetUser_Input() / GetUser_Input.new instead')
  static GetUser_Input create() => GetUser_Input._();
  static $pb.GeneratedMessage $_createMessage() => GetUser_Input._();
  @$core.override
  GetUser_Input createEmptyInstance() => GetUser_Input._();
  @$core.pragma('dart2js:noInline')
  static GetUser_Input getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetUser_Input>(
          GetUser_Input.$_createMessage);
  static GetUser_Input? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userName => $_getSZ(0);
  @$pb.TagNumber(1)
  set userName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserName() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserName() => $_clearField(1);
}

class GetUser_Output extends $pb.GeneratedMessage {
  factory GetUser_Output({
    $0.PBUser? user,
  }) {
    final result = GetUser_Output._();
    if (user != null) result.user = user;
    return result;
  }

  GetUser_Output._();

  factory GetUser_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUser_Output()..mergeFromBuffer(data, registry);
  factory GetUser_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUser_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUser.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: GetUser_Output.$_createMessage)
    ..aOM<$0.PBUser>(1, _omitFieldNames ? '' : 'user',
        subBuilder: $0.PBUser.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUser_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUser_Output copyWith(void Function(GetUser_Output) updates) =>
      super.copyWith((message) => updates(message as GetUser_Output))
          as GetUser_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetUser_Output() / GetUser_Output.new instead')
  static GetUser_Output create() => GetUser_Output._();
  static $pb.GeneratedMessage $_createMessage() => GetUser_Output._();
  @$core.override
  GetUser_Output createEmptyInstance() => GetUser_Output._();
  @$core.pragma('dart2js:noInline')
  static GetUser_Output getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<GetUser_Output>(
          GetUser_Output.$_createMessage);
  static GetUser_Output? _defaultInstance;

  @$pb.TagNumber(1)
  $0.PBUser get user => $_getN(0);
  @$pb.TagNumber(1)
  set user($0.PBUser value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasUser() => $_has(0);
  @$pb.TagNumber(1)
  void clearUser() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.PBUser ensureUser() => $_ensure(0);
}

/// get user
class GetUser extends $pb.GeneratedMessage {
  factory GetUser() => GetUser._();

  GetUser._();

  factory GetUser.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUser()..mergeFromBuffer(data, registry);
  factory GetUser.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      GetUser()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetUser',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: GetUser.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUser clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetUser copyWith(void Function(GetUser) updates) =>
      super.copyWith((message) => updates(message as GetUser)) as GetUser;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use GetUser() / GetUser.new instead')
  static GetUser create() => GetUser._();
  static $pb.GeneratedMessage $_createMessage() => GetUser._();
  @$core.override
  GetUser createEmptyInstance() => GetUser._();
  @$core.pragma('dart2js:noInline')
  static GetUser getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetUser>(GetUser.$_createMessage);
  static GetUser? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
