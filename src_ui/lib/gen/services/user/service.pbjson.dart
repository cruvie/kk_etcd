// This is a generated file - do not edit.
//
// Generated from services/user/service.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, prefer_relative_imports
// ignore_for_file: unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

import '../../models/pb_user_kk_etcd.pbjson.dart' as $8;
import 'GetUser.pbjson.dart' as $0;
import 'Login.pbjson.dart' as $1;
import 'Logout.pbjson.dart' as $2;
import 'MyInfo.pbjson.dart' as $3;
import 'UserAdd.pbjson.dart' as $4;
import 'UserDelete.pbjson.dart' as $5;
import 'UserGrantRole.pbjson.dart' as $6;
import 'UserList.pbjson.dart' as $7;

const $core.Map<$core.String, $core.dynamic> UserServiceBase$json = {
  '1': 'User',
  '2': [
    {
      '1': 'GetUser',
      '2': '.kk_etcd.GetUser.Input',
      '3': '.kk_etcd.GetUser.Output',
      '4': {}
    },
    {
      '1': 'Login',
      '2': '.kk_etcd.Login.Input',
      '3': '.kk_etcd.Login.Output',
      '4': {}
    },
    {
      '1': 'Logout',
      '2': '.kk_etcd.Logout.Input',
      '3': '.kk_etcd.Logout.Output',
      '4': {}
    },
    {
      '1': 'MyInfo',
      '2': '.kk_etcd.MyInfo.Input',
      '3': '.kk_etcd.MyInfo.Output',
      '4': {}
    },
    {
      '1': 'UserAdd',
      '2': '.kk_etcd.UserAdd.Input',
      '3': '.kk_etcd.UserAdd.Output',
      '4': {}
    },
    {
      '1': 'UserDelete',
      '2': '.kk_etcd.UserDelete.Input',
      '3': '.kk_etcd.UserDelete.Output',
      '4': {}
    },
    {
      '1': 'UserGrantRole',
      '2': '.kk_etcd.UserGrantRole.Input',
      '3': '.kk_etcd.UserGrantRole.Output',
      '4': {}
    },
    {
      '1': 'UserList',
      '2': '.kk_etcd.UserList.Input',
      '3': '.kk_etcd.UserList.Output',
      '4': {}
    },
  ],
};

@$core.Deprecated('Use userServiceDescriptor instead')
const $core.Map<$core.String, $core.Map<$core.String, $core.dynamic>>
    UserServiceBase$messageJson = {
  '.kk_etcd.GetUser.Input': $0.GetUser_Input$json,
  '.kk_etcd.GetUser.Output': $0.GetUser_Output$json,
  '.kk_etcd.PBUser': $8.PBUser$json,
  '.kk_etcd.Login.Input': $1.Login_Input$json,
  '.kk_etcd.Login.Output': $1.Login_Output$json,
  '.kk_etcd.Logout.Input': $2.Logout_Input$json,
  '.kk_etcd.Logout.Output': $2.Logout_Output$json,
  '.kk_etcd.MyInfo.Input': $3.MyInfo_Input$json,
  '.kk_etcd.MyInfo.Output': $3.MyInfo_Output$json,
  '.kk_etcd.UserAdd.Input': $4.UserAdd_Input$json,
  '.kk_etcd.UserAdd.Output': $4.UserAdd_Output$json,
  '.kk_etcd.UserDelete.Input': $5.UserDelete_Input$json,
  '.kk_etcd.UserDelete.Output': $5.UserDelete_Output$json,
  '.kk_etcd.UserGrantRole.Input': $6.UserGrantRole_Input$json,
  '.kk_etcd.UserGrantRole.Output': $6.UserGrantRole_Output$json,
  '.kk_etcd.UserList.Input': $7.UserList_Input$json,
  '.kk_etcd.UserList.Output': $7.UserList_Output$json,
  '.kk_etcd.PBListUser': $8.PBListUser$json,
};

/// Descriptor for `User`. Decode as a `google.protobuf.ServiceDescriptorProto`.
final $typed_data.Uint8List userServiceDescriptor = $convert.base64Decode(
    'CgRVc2VyEkEKB0dldFVzZXISFi5ra19ldGNkLkdldFVzZXIuSW5wdXQaFy5ra19ldGNkLkdldF'
    'VzZXIuT3V0cHV0IgWKph0BARI2CgVMb2dpbhIULmtrX2V0Y2QuTG9naW4uSW5wdXQaFS5ra19l'
    'dGNkLkxvZ2luLk91dHB1dCIAEj4KBkxvZ291dBIVLmtrX2V0Y2QuTG9nb3V0LklucHV0GhYua2'
    'tfZXRjZC5Mb2dvdXQuT3V0cHV0IgWKph0BARI+CgZNeUluZm8SFS5ra19ldGNkLk15SW5mby5J'
    'bnB1dBoWLmtrX2V0Y2QuTXlJbmZvLk91dHB1dCIFiqYdAQESQQoHVXNlckFkZBIWLmtrX2V0Y2'
    'QuVXNlckFkZC5JbnB1dBoXLmtrX2V0Y2QuVXNlckFkZC5PdXRwdXQiBYqmHQEBEkoKClVzZXJE'
    'ZWxldGUSGS5ra19ldGNkLlVzZXJEZWxldGUuSW5wdXQaGi5ra19ldGNkLlVzZXJEZWxldGUuT3'
    'V0cHV0IgWKph0BARJTCg1Vc2VyR3JhbnRSb2xlEhwua2tfZXRjZC5Vc2VyR3JhbnRSb2xlLklu'
    'cHV0Gh0ua2tfZXRjZC5Vc2VyR3JhbnRSb2xlLk91dHB1dCIFiqYdAQESRAoIVXNlckxpc3QSFy'
    '5ra19ldGNkLlVzZXJMaXN0LklucHV0Ghgua2tfZXRjZC5Vc2VyTGlzdC5PdXRwdXQiBYqmHQEB');
