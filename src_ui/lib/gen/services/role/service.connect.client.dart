//
//  Generated code. Do not modify.
//  source: services/role/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "RoleAdd.pb.dart" as servicesroleRoleAdd;
import "service.connect.spec.dart" as specs;
import "RoleDelete.pb.dart" as servicesroleRoleDelete;
import "RoleGet.pb.dart" as servicesroleRoleGet;
import "RoleGrantPermission.pb.dart" as servicesroleRoleGrantPermission;
import "RoleList.pb.dart" as servicesroleRoleList;
import "RoleRevokePermission.pb.dart" as servicesroleRoleRevokePermission;

extension type RoleClient (connect.Transport _transport) {
  Future<servicesroleRoleAdd.RoleAdd_Output> roleAdd(
    servicesroleRoleAdd.RoleAdd_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Role.roleAdd,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesroleRoleDelete.RoleDelete_Output> roleDelete(
    servicesroleRoleDelete.RoleDelete_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Role.roleDelete,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesroleRoleGet.RoleGet_Output> roleGet(
    servicesroleRoleGet.RoleGet_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Role.roleGet,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesroleRoleGrantPermission.RoleGrantPermission_Output> roleGrantPermission(
    servicesroleRoleGrantPermission.RoleGrantPermission_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Role.roleGrantPermission,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesroleRoleList.RoleList_Output> roleList(
    servicesroleRoleList.RoleList_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Role.roleList,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesroleRoleRevokePermission.RoleRevokePermission_Output> roleRevokePermission(
    servicesroleRoleRevokePermission.RoleRevokePermission_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.Role.roleRevokePermission,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
