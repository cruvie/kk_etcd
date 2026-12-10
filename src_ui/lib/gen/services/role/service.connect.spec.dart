//
//  Generated code. Do not modify.
//  source: services/role/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "RoleAdd.pb.dart" as servicesroleRoleAdd;
import "RoleDelete.pb.dart" as servicesroleRoleDelete;
import "RoleGet.pb.dart" as servicesroleRoleGet;
import "RoleGrantPermission.pb.dart" as servicesroleRoleGrantPermission;
import "RoleList.pb.dart" as servicesroleRoleList;
import "RoleRevokePermission.pb.dart" as servicesroleRoleRevokePermission;

abstract final class Role {
  /// Fully-qualified name of the Role service.
  static const name = 'kk_etcd.Role';

  static const roleAdd = connect.Spec(
    '/$name/RoleAdd',
    connect.StreamType.unary,
    servicesroleRoleAdd.RoleAdd_Input.new,
    servicesroleRoleAdd.RoleAdd_Output.new,
  );

  static const roleDelete = connect.Spec(
    '/$name/RoleDelete',
    connect.StreamType.unary,
    servicesroleRoleDelete.RoleDelete_Input.new,
    servicesroleRoleDelete.RoleDelete_Output.new,
  );

  static const roleGet = connect.Spec(
    '/$name/RoleGet',
    connect.StreamType.unary,
    servicesroleRoleGet.RoleGet_Input.new,
    servicesroleRoleGet.RoleGet_Output.new,
  );

  static const roleGrantPermission = connect.Spec(
    '/$name/RoleGrantPermission',
    connect.StreamType.unary,
    servicesroleRoleGrantPermission.RoleGrantPermission_Input.new,
    servicesroleRoleGrantPermission.RoleGrantPermission_Output.new,
  );

  static const roleList = connect.Spec(
    '/$name/RoleList',
    connect.StreamType.unary,
    servicesroleRoleList.RoleList_Input.new,
    servicesroleRoleList.RoleList_Output.new,
  );

  static const roleRevokePermission = connect.Spec(
    '/$name/RoleRevokePermission',
    connect.StreamType.unary,
    servicesroleRoleRevokePermission.RoleRevokePermission_Input.new,
    servicesroleRoleRevokePermission.RoleRevokePermission_Output.new,
  );
}
