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

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ServiceApi {
  final $pb.RpcClient _client;

  ServiceApi(this._client);

  $async.Future<$0.DeregisterService_Output> deregisterService(
          $pb.ClientContext? ctx, $0.DeregisterService_Input request) =>
      _client.invoke<$0.DeregisterService_Output>(ctx, 'Service',
          'DeregisterService', request, $0.DeregisterService_Output());
  $async.Future<$1.ServiceList_Output> serviceList(
          $pb.ClientContext? ctx, $1.ServiceList_Input request) =>
      _client.invoke<$1.ServiceList_Output>(
          ctx, 'Service', 'ServiceList', request, $1.ServiceList_Output());
}
