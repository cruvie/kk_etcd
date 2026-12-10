// This is a generated file - do not edit.
//
// Generated from services/kv/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'KVDel.pb.dart' as $0;
import 'KVGet.pb.dart' as $1;
import 'KVList.pb.dart' as $2;
import 'KVPut.pb.dart' as $3;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class KVApi {
  final $pb.RpcClient _client;

  KVApi(this._client);

  $async.Future<$0.KVDel_Output> kVDel(
          $pb.ClientContext? ctx, $0.KVDel_Input request) =>
      _client.invoke<$0.KVDel_Output>(
          ctx, 'KV', 'KVDel', request, $0.KVDel_Output());
  $async.Future<$1.KVGet_Output> kVGet(
          $pb.ClientContext? ctx, $1.KVGet_Input request) =>
      _client.invoke<$1.KVGet_Output>(
          ctx, 'KV', 'KVGet', request, $1.KVGet_Output());
  $async.Future<$2.KVList_Output> kVList(
          $pb.ClientContext? ctx, $2.KVList_Input request) =>
      _client.invoke<$2.KVList_Output>(
          ctx, 'KV', 'KVList', request, $2.KVList_Output());
  $async.Future<$3.KVPut_Output> kVPut(
          $pb.ClientContext? ctx, $3.KVPut_Input request) =>
      _client.invoke<$3.KVPut_Output>(
          ctx, 'KV', 'KVPut', request, $3.KVPut_Output());
}
