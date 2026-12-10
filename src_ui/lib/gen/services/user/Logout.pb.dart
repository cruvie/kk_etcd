// This is a generated file - do not edit.
//
// Generated from services/user/Logout.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

class Logout_Input extends $pb.GeneratedMessage {
  factory Logout_Input() => Logout_Input._();

  Logout_Input._();

  factory Logout_Input.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Logout_Input()..mergeFromBuffer(data, registry);
  factory Logout_Input.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Logout_Input()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Logout.Input',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: Logout_Input.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Logout_Input clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Logout_Input copyWith(void Function(Logout_Input) updates) =>
      super.copyWith((message) => updates(message as Logout_Input))
          as Logout_Input;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Logout_Input() / Logout_Input.new instead')
  static Logout_Input create() => Logout_Input._();
  static $pb.GeneratedMessage $_createMessage() => Logout_Input._();
  @$core.override
  Logout_Input createEmptyInstance() => Logout_Input._();
  @$core.pragma('dart2js:noInline')
  static Logout_Input getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Logout_Input>(
          Logout_Input.$_createMessage);
  static Logout_Input? _defaultInstance;
}

class Logout_Output extends $pb.GeneratedMessage {
  factory Logout_Output() => Logout_Output._();

  Logout_Output._();

  factory Logout_Output.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Logout_Output()..mergeFromBuffer(data, registry);
  factory Logout_Output.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Logout_Output()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Logout.Output',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: Logout_Output.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Logout_Output clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Logout_Output copyWith(void Function(Logout_Output) updates) =>
      super.copyWith((message) => updates(message as Logout_Output))
          as Logout_Output;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Logout_Output() / Logout_Output.new instead')
  static Logout_Output create() => Logout_Output._();
  static $pb.GeneratedMessage $_createMessage() => Logout_Output._();
  @$core.override
  Logout_Output createEmptyInstance() => Logout_Output._();
  @$core.pragma('dart2js:noInline')
  static Logout_Output getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Logout_Output>(
          Logout_Output.$_createMessage);
  static Logout_Output? _defaultInstance;
}

/// logout
class Logout extends $pb.GeneratedMessage {
  factory Logout() => Logout._();

  Logout._();

  factory Logout.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Logout()..mergeFromBuffer(data, registry);
  factory Logout.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      Logout()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Logout',
      package: const $pb.PackageName(_omitMessageNames ? '' : 'kk_etcd'),
      createEmptyInstance: Logout.$_createMessage)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Logout clone() => deepCopy();
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Logout copyWith(void Function(Logout) updates) =>
      super.copyWith((message) => updates(message as Logout)) as Logout;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  @$core.Deprecated('Use Logout() / Logout.new instead')
  static Logout create() => Logout._();
  static $pb.GeneratedMessage $_createMessage() => Logout._();
  @$core.override
  Logout createEmptyInstance() => Logout._();
  @$core.pragma('dart2js:noInline')
  static Logout getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Logout>(Logout.$_createMessage);
  static Logout? _defaultInstance;
}

const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
