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
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class KVServiceBase extends $pb.GeneratedService {
  $async.Future<$0.KVDel_Output> kVDel(
      $pb.ServerContext ctx, $0.KVDel_Input request);
  $async.Future<$1.KVGet_Output> kVGet(
      $pb.ServerContext ctx, $1.KVGet_Input request);
  $async.Future<$2.KVList_Output> kVList(
      $pb.ServerContext ctx, $2.KVList_Input request);
  $async.Future<$3.KVPut_Output> kVPut(
      $pb.ServerContext ctx, $3.KVPut_Input request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'KVDel':
        return $0.KVDel_Input();
      case 'KVGet':
        return $1.KVGet_Input();
      case 'KVList':
        return $2.KVList_Input();
      case 'KVPut':
        return $3.KVPut_Input();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'KVDel':
        return kVDel(ctx, request as $0.KVDel_Input);
      case 'KVGet':
        return kVGet(ctx, request as $1.KVGet_Input);
      case 'KVList':
        return kVList(ctx, request as $2.KVList_Input);
      case 'KVPut':
        return kVPut(ctx, request as $3.KVPut_Input);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => KVServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => KVServiceBase$messageJson;
}
