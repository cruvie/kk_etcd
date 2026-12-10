// This is a generated file - do not edit.
//
// Generated from services/service/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:async' as $async;
import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import 'DeregisterService.pb.dart' as $0;
import 'ServiceList.pb.dart' as $1;
import 'service.pbjson.dart';

export 'service.pb.dart';

abstract class ServiceBase extends $pb.GeneratedService {
  $async.Future<$0.DeregisterService_Output> deregisterService(
      $pb.ServerContext ctx, $0.DeregisterService_Input request);
  $async.Future<$1.ServiceList_Output> serviceList(
      $pb.ServerContext ctx, $1.ServiceList_Input request);

  $pb.GeneratedMessage createRequest($core.String methodName) {
    switch (methodName) {
      case 'DeregisterService':
        return $0.DeregisterService_Input();
      case 'ServiceList':
        return $1.ServiceList_Input();
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $async.Future<$pb.GeneratedMessage> handleCall($pb.ServerContext ctx,
      $core.String methodName, $pb.GeneratedMessage request) {
    switch (methodName) {
      case 'DeregisterService':
        return deregisterService(ctx, request as $0.DeregisterService_Input);
      case 'ServiceList':
        return serviceList(ctx, request as $1.ServiceList_Input);
      default:
        throw $core.ArgumentError('Unknown method: $methodName');
    }
  }

  $core.Map<$core.String, $core.dynamic> get $json => ServiceBase$json;
  $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
      get $messageJson => ServiceBase$messageJson;
}
