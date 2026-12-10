// This is a generated file - do not edit.
//
// Generated from services/user/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'GetUser.pb.dart' as $0;
import 'Login.pb.dart' as $1;
import 'Logout.pb.dart' as $2;
import 'MyInfo.pb.dart' as $3;
import 'UserAdd.pb.dart' as $4;
import 'UserDelete.pb.dart' as $5;
import 'UserGrantRole.pb.dart' as $6;
import 'UserList.pb.dart' as $7;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class UserApi {
  final $pb.RpcClient _client;

  UserApi(this._client);

  $async.Future<$0.GetUser_Output> getUser(
          $pb.ClientContext? ctx, $0.GetUser_Input request) =>
      _client.invoke<$0.GetUser_Output>(
          ctx, 'User', 'GetUser', request, $0.GetUser_Output());
  $async.Future<$1.Login_Output> login(
          $pb.ClientContext? ctx, $1.Login_Input request) =>
      _client.invoke<$1.Login_Output>(
          ctx, 'User', 'Login', request, $1.Login_Output());
  $async.Future<$2.Logout_Output> logout(
          $pb.ClientContext? ctx, $2.Logout_Input request) =>
      _client.invoke<$2.Logout_Output>(
          ctx, 'User', 'Logout', request, $2.Logout_Output());
  $async.Future<$3.MyInfo_Output> myInfo(
          $pb.ClientContext? ctx, $3.MyInfo_Input request) =>
      _client.invoke<$3.MyInfo_Output>(
          ctx, 'User', 'MyInfo', request, $3.MyInfo_Output());
  $async.Future<$4.UserAdd_Output> userAdd(
          $pb.ClientContext? ctx, $4.UserAdd_Input request) =>
      _client.invoke<$4.UserAdd_Output>(
          ctx, 'User', 'UserAdd', request, $4.UserAdd_Output());
  $async.Future<$5.UserDelete_Output> userDelete(
          $pb.ClientContext? ctx, $5.UserDelete_Input request) =>
      _client.invoke<$5.UserDelete_Output>(
          ctx, 'User', 'UserDelete', request, $5.UserDelete_Output());
  $async.Future<$6.UserGrantRole_Output> userGrantRole(
          $pb.ClientContext? ctx, $6.UserGrantRole_Input request) =>
      _client.invoke<$6.UserGrantRole_Output>(
          ctx, 'User', 'UserGrantRole', request, $6.UserGrantRole_Output());
  $async.Future<$7.UserList_Output> userList(
          $pb.ClientContext? ctx, $7.UserList_Input request) =>
      _client.invoke<$7.UserList_Output>(
          ctx, 'User', 'UserList', request, $7.UserList_Output());
}
