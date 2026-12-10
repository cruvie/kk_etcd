// This is a generated file - do not edit.
//
// Generated from services/user/Login.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Login_Input extends $pb.GeneratedMessage {
  factory Login_Input({
    $core.String? userName,
    $core.String? password,
  }) {
    final result = Login_Input._();
    if (userName != null) result.userName = userName;
    if (password != null) result.password = password;
    return result;
  }

  Login_Input._();

  factory Login_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Login_Input()..mergeFromBuffer(data, registry);
  factory Login_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Login_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Login.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: Login_Input.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'userName')
    ..aOS(2, _omitFieldNames ? '' : 'password')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Login_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Login_Input copyWith(void Function(Login_Input) updates) =>
      super.copyWith((message) => updates(message as Login_Input))
          as Login_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Login_Input() / Login_Input.new instead')
  static Login_Input create() => Login_Input._();
  static $pb.GeneratedMessage $_createMessage() => Login_Input._();
  @$core.override
  Login_Input createEmptyInstance() => Login_Input._();
  @$core.pragma('dart2js:noInline')
  static Login_Input getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Login_Input>(
          Login_Input.$_createMessage);
  static Login_Input? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get userName => $_getSZ(0);
  @$pb.TagNumber(1)
  set userName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasUserName() => $_has(0);
  @$pb.TagNumber(1)
  void clearUserName() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get password => $_getSZ(1);
  @$pb.TagNumber(2)
  set password($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPassword() => $_has(1);
  @$pb.TagNumber(2)
  void clearPassword() => $_clearField(2);
}

class Login_Output extends $pb.GeneratedMessage {
  factory Login_Output({
    $core.String? token,
  }) {
    final result = Login_Output._();
    if (token != null) result.token = token;
    return result;
  }

  Login_Output._();

  factory Login_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Login_Output()..mergeFromBuffer(data, registry);
  factory Login_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Login_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Login.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: Login_Output.$_createMessage)
    ..aOS(1, _omitFieldNames ? '' : 'token')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Login_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Login_Output copyWith(void Function(Login_Output) updates) =>
      super.copyWith((message) => updates(message as Login_Output))
          as Login_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Login_Output() / Login_Output.new instead')
  static Login_Output create() => Login_Output._();
  static $pb.GeneratedMessage $_createMessage() => Login_Output._();
  @$core.override
  Login_Output createEmptyInstance() => Login_Output._();
  @$core.pragma('dart2js:noInline')
  static Login_Output getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Login_Output>(
          Login_Output.$_createMessage);
  static Login_Output? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get token => $_getSZ(0);
  @$pb.TagNumber(1)
  set token($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasToken() => $_has(0);
  @$pb.TagNumber(1)
  void clearToken() => $_clearField(1);
}

/// login
class Login extends $pb.GeneratedMessage {
  factory Login() => Login._();

  Login._();

  factory Login.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Login()..mergeFromBuffer(data, registry);
  factory Login.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Login()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Login',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: Login.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Login clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Login copyWith(void Function(Login) updates) =>
      super.copyWith((message) => updates(message as Login)) as Login;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Login() / Login.new instead')
  static Login create() => Login._();
  static $pb.GeneratedMessage $_createMessage() => Login._();
  @$core.override
  Login createEmptyInstance() => Login._();
  @$core.pragma('dart2js:noInline')
  static Login getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Login>(Login.$_createMessage);
  static Login? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
