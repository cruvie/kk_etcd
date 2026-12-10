// This is a generated file - do not edit.
//
// Generated from models/pb_user_kk_etcd.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class PBUser extends $pb.GeneratedMessage {
  factory PBUser({
    $core.String? userName,
    $core.String? password,
    $core.Iterable<$core.String>? roles,
  }) {
    final result = PBUser._();
    if (userName != null) result.userName = userName;
    if (password != null) result.password = password;
    if (roles != null) result.roles.addAll(roles);
    return result;
  }

  PBUser._();

  factory PBUser.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PBUser()..mergeFromBuffer(data, registry);
  factory PBUser.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PBUser()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PBUser',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: PBUser.$_createMessage)
    ..aOS(2, _omitFieldNames ? '' : 'userName')
    ..aOS(3, _omitFieldNames ? '' : 'password')
    ..pPS(4, _omitFieldNames ? '' : 'roles')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PBUser clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PBUser copyWith(void Function(PBUser) updates) =>
      super.copyWith((message) => updates(message as PBUser)) as PBUser;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PBUser() / PBUser.new instead')
  static PBUser create() => PBUser._();
  static $pb.GeneratedMessage $_createMessage() => PBUser._();
  @$core.override
  PBUser createEmptyInstance() => PBUser._();
  @$core.pragma('dart2js:noInline')
  static PBUser getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PBUser>(PBUser.$_createMessage);
  static PBUser? _defaultInstance;

  @$pb.TagNumber(2)
  $core.String get userName => $_getSZ(0);
  @$pb.TagNumber(2)
  set userName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(2)
  $core.bool hasUserName() => $_has(0);
  @$pb.TagNumber(2)
  void clearUserName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get password => $_getSZ(1);
  @$pb.TagNumber(3)
  set password($core.String value) => $_setString(1, value);
  @$pb.TagNumber(3)
  $core.bool hasPassword() => $_has(1);
  @$pb.TagNumber(3)
  void clearPassword() => $_clearField(3);

  @$pb.TagNumber(4)
  $pb.PbList<$core.String> get roles => $_getList(2);
}

class PBListUser extends $pb.GeneratedMessage {
  factory PBListUser({
    $core.Iterable<PBUser>? listUser,
  }) {
    final result = PBListUser._();
    if (listUser != null) result.listUser.addAll(listUser);
    return result;
  }

  PBListUser._();

  factory PBListUser.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PBListUser()..mergeFromBuffer(data, registry);
  factory PBListUser.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      PBListUser()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PBListUser',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: PBListUser.$_createMessage)
    ..pPM<PBUser>(1, _omitFieldNames ? '' : 'listUser',
        subBuilder: PBUser.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PBListUser clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PBListUser copyWith(void Function(PBListUser) updates) =>
      super.copyWith((message) => updates(message as PBListUser)) as PBListUser;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use PBListUser() / PBListUser.new instead')
  static PBListUser create() => PBListUser._();
  static $pb.GeneratedMessage $_createMessage() => PBListUser._();
  @$core.override
  PBListUser createEmptyInstance() => PBListUser._();
  @$core.pragma('dart2js:noInline')
  static PBListUser getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PBListUser>(PBListUser.$_createMessage);
  static PBListUser? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<PBUser> get listUser => $_getList(0);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
