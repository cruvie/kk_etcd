// This is a generated file - do not edit.
//
// Generated from services/service/ServiceList.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../models/pb_service_kk_etcd.pb.dart' as $0;
import '../../models/pb_service_registration.pbenum.dart' as $1;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class ServiceList_Input extends $pb.GeneratedMessage {
  factory ServiceList_Input({
    $1.PBServiceType? serviceType,
    $core.String? serviceName,
  }) {
    final result = ServiceList_Input._();
    if (serviceType != null) result.serviceType = serviceType;
    if (serviceName != null) result.serviceName = serviceName;
    return result;
  }

  ServiceList_Input._();

  factory ServiceList_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ServiceList_Input()..mergeFromBuffer(data, registry);
  factory ServiceList_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ServiceList_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ServiceList.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: ServiceList_Input.$_createMessage)
    ..aE<$1.PBServiceType>(1, _omitFieldNames ? '' : 'serviceType',
        enumValues: $1.PBServiceType.values)
    ..aOS(2, _omitFieldNames ? '' : 'serviceName')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServiceList_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServiceList_Input copyWith(void Function(ServiceList_Input) updates) =>
      super.copyWith((message) => updates(message as ServiceList_Input))
          as ServiceList_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ServiceList_Input() / ServiceList_Input.new instead')
  static ServiceList_Input create() => ServiceList_Input._();
  static $pb.GeneratedMessage $_createMessage() => ServiceList_Input._();
  @$core.override
  ServiceList_Input createEmptyInstance() => ServiceList_Input._();
  @$core.pragma('dart2js:noInline')
  static ServiceList_Input getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ServiceList_Input>(
          ServiceList_Input.$_createMessage);
  static ServiceList_Input? _defaultInstance;

  @$pb.TagNumber(1)
  $1.PBServiceType get serviceType => $_getN(0);
  @$pb.TagNumber(1)
  set serviceType($1.PBServiceType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasServiceType() => $_has(0);
  @$pb.TagNumber(1)
  void clearServiceType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get serviceName => $_getSZ(1);
  @$pb.TagNumber(2)
  set serviceName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasServiceName() => $_has(1);
  @$pb.TagNumber(2)
  void clearServiceName() => $_clearField(2);
}

class ServiceList_Output extends $pb.GeneratedMessage {
  factory ServiceList_Output({
    $0.PBListService? serviceList,
  }) {
    final result = ServiceList_Output._();
    if (serviceList != null) result.serviceList = serviceList;
    return result;
  }

  ServiceList_Output._();

  factory ServiceList_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ServiceList_Output()..mergeFromBuffer(data, registry);
  factory ServiceList_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ServiceList_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ServiceList.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: ServiceList_Output.$_createMessage)
    ..aOM<$0.PBListService>(1, _omitFieldNames ? '' : 'serviceList',
        subBuilder: $0.PBListService.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServiceList_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServiceList_Output copyWith(void Function(ServiceList_Output) updates) =>
      super.copyWith((message) => updates(message as ServiceList_Output))
          as ServiceList_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ServiceList_Output() / ServiceList_Output.new instead')
  static ServiceList_Output create() => ServiceList_Output._();
  static $pb.GeneratedMessage $_createMessage() => ServiceList_Output._();
  @$core.override
  ServiceList_Output createEmptyInstance() => ServiceList_Output._();
  @$core.pragma('dart2js:noInline')
  static ServiceList_Output getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ServiceList_Output>(
          ServiceList_Output.$_createMessage);
  static ServiceList_Output? _defaultInstance;

  @$pb.TagNumber(1)
  $0.PBListService get serviceList => $_getN(0);
  @$pb.TagNumber(1)
  set serviceList($0.PBListService value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasServiceList() => $_has(0);
  @$pb.TagNumber(1)
  void clearServiceList() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.PBListService ensureServiceList() => $_ensure(0);
}

/// list server
class ServiceList extends $pb.GeneratedMessage {
  factory ServiceList() => ServiceList._();

  ServiceList._();

  factory ServiceList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ServiceList()..mergeFromBuffer(data, registry);
  factory ServiceList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      ServiceList()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ServiceList',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: ServiceList.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServiceList clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServiceList copyWith(void Function(ServiceList) updates) =>
      super.copyWith((message) => updates(message as ServiceList))
          as ServiceList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use ServiceList() / ServiceList.new instead')
  static ServiceList create() => ServiceList._();
  static $pb.GeneratedMessage $_createMessage() => ServiceList._();
  @$core.override
  ServiceList createEmptyInstance() => ServiceList._();
  @$core.pragma('dart2js:noInline')
  static ServiceList getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ServiceList>(
          ServiceList.$_createMessage);
  static ServiceList? _defaultInstance;
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
