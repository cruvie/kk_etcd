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

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class RoleApi {
  final $pb.RpcClient _client;

  RoleApi(this._client);

  $async.Future<$0.RoleAdd_Output> roleAdd(
          $pb.ClientContext? ctx, $0.RoleAdd_Input request) =>
      _client.invoke<$0.RoleAdd_Output>(
          ctx, 'Role', 'RoleAdd', request, $0.RoleAdd_Output());
  $async.Future<$1.RoleDelete_Output> roleDelete(
          $pb.ClientContext? ctx, $1.RoleDelete_Input request) =>
      _client.invoke<$1.RoleDelete_Output>(
          ctx, 'Role', 'RoleDelete', request, $1.RoleDelete_Output());
  $async.Future<$2.RoleGet_Output> roleGet(
          $pb.ClientContext? ctx, $2.RoleGet_Input request) =>
      _client.invoke<$2.RoleGet_Output>(
          ctx, 'Role', 'RoleGet', request, $2.RoleGet_Output());
  $async.Future<$3.RoleGrantPermission_Output> roleGrantPermission(
          $pb.ClientContext? ctx, $3.RoleGrantPermission_Input request) =>
      _client.invoke<$3.RoleGrantPermission_Output>(ctx, 'Role',
          'RoleGrantPermission', request, $3.RoleGrantPermission_Output());
  $async.Future<$4.RoleList_Output> roleList(
          $pb.ClientContext? ctx, $4.RoleList_Input request) =>
      _client.invoke<$4.RoleList_Output>(
          ctx, 'Role', 'RoleList', request, $4.RoleList_Output());
  $async.Future<$5.RoleRevokePermission_Output> roleRevokePermission(
          $pb.ClientContext? ctx, $5.RoleRevokePermission_Input request) =>
      _client.invoke<$5.RoleRevokePermission_Output>(ctx, 'Role',
          'RoleRevokePermission', request, $5.RoleRevokePermission_Output());
}
