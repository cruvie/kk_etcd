// This is a generated file - do not edit.
//
// Generated from services/role/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'RoleAdd.pb.dart' as $0;
import 'RoleDelete.pb.dart' as $1;
import 'RoleGet.pb.dart' as $2;
import 'RoleGrantPermission.pb.dart' as $3;
import 'RoleList.pb.dart' as $4;
import 'RoleRevokePermission.pb.dart' as $5;
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class RoleServiceBase extends $pb.GeneratedService {
  $async.Future<$0.RoleAdd_Output> roleAdd(
      $pb.ServerContext ctx, $0.RoleAdd_Input request);
  $async.Future<$1.RoleDelete_Output> roleDelete(
      $pb.ServerContext ctx, $1.RoleDelete_Input request);
  $async.Future<$2.RoleGet_Output> roleGet(
      $pb.ServerContext ctx, $2.RoleGet_Input request);
  $async.Future<$3.RoleGrantPermission_Output> roleGrantPermission(
      $pb.ServerContext ctx, $3.RoleGrantPermission_Input request);
  $async.Future<$4.RoleList_Output> roleList(
      $pb.ServerContext ctx, $4.RoleList_Input request);
  $async.Future<$5.RoleRevokePermission_Output> roleRevokePermission(
      $pb.ServerContext ctx, $5.RoleRevokePermission_Input request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'RoleAdd':
        return $0.RoleAdd_Input();
      case 'RoleDelete':
        return $1.RoleDelete_Input();
      case 'RoleGet':
        return $2.RoleGet_Input();
      case 'RoleGrantPermission':
        return $3.RoleGrantPermission_Input();
      case 'RoleList':
        return $4.RoleList_Input();
      case 'RoleRevokePermission':
        return $5.RoleRevokePermission_Input();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'RoleAdd':
        return roleAdd(ctx, request as $0.RoleAdd_Input);
      case 'RoleDelete':
        return roleDelete(ctx, request as $1.RoleDelete_Input);
      case 'RoleGet':
        return roleGet(ctx, request as $2.RoleGet_Input);
      case 'RoleGrantPermission':
        return roleGrantPermission(
            ctx, request as $3.RoleGrantPermission_Input);
      case 'RoleList':
        return roleList(ctx, request as $4.RoleList_Input);
      case 'RoleRevokePermission':
        return roleRevokePermission(
            ctx, request as $5.RoleRevokePermission_Input);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => RoleServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => RoleServiceBase$messageJson;
}
