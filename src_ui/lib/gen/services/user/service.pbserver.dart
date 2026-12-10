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
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class UserServiceBase extends $pb.GeneratedService {
  $async.Future<$0.GetUser_Output> getUser(
      $pb.ServerContext ctx, $0.GetUser_Input request);
  $async.Future<$1.Login_Output> login(
      $pb.ServerContext ctx, $1.Login_Input request);
  $async.Future<$2.Logout_Output> logout(
      $pb.ServerContext ctx, $2.Logout_Input request);
  $async.Future<$3.MyInfo_Output> myInfo(
      $pb.ServerContext ctx, $3.MyInfo_Input request);
  $async.Future<$4.UserAdd_Output> userAdd(
      $pb.ServerContext ctx, $4.UserAdd_Input request);
  $async.Future<$5.UserDelete_Output> userDelete(
      $pb.ServerContext ctx, $5.UserDelete_Input request);
  $async.Future<$6.UserGrantRole_Output> userGrantRole(
      $pb.ServerContext ctx, $6.UserGrantRole_Input request);
  $async.Future<$7.UserList_Output> userList(
      $pb.ServerContext ctx, $7.UserList_Input request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'GetUser':
        return $0.GetUser_Input();
      case 'Login':
        return $1.Login_Input();
      case 'Logout':
        return $2.Logout_Input();
      case 'MyInfo':
        return $3.MyInfo_Input();
      case 'UserAdd':
        return $4.UserAdd_Input();
      case 'UserDelete':
        return $5.UserDelete_Input();
      case 'UserGrantRole':
        return $6.UserGrantRole_Input();
      case 'UserList':
        return $7.UserList_Input();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'GetUser':
        return getUser(ctx, request as $0.GetUser_Input);
      case 'Login':
        return login(ctx, request as $1.Login_Input);
      case 'Logout':
        return logout(ctx, request as $2.Logout_Input);
      case 'MyInfo':
        return myInfo(ctx, request as $3.MyInfo_Input);
      case 'UserAdd':
        return userAdd(ctx, request as $4.UserAdd_Input);
      case 'UserDelete':
        return userDelete(ctx, request as $5.UserDelete_Input);
      case 'UserGrantRole':
        return userGrantRole(ctx, request as $6.UserGrantRole_Input);
      case 'UserList':
        return userList(ctx, request as $7.UserList_Input);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => UserServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => UserServiceBase$messageJson;
}
