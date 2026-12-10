//
//  Generated code. Do not modify.
//  source: services/user/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "GetUser.pb.dart" as servicesuserGetUser;
import "Login.pb.dart" as servicesuserLogin;
import "Logout.pb.dart" as servicesuserLogout;
import "MyInfo.pb.dart" as servicesuserMyInfo;
import "UserAdd.pb.dart" as servicesuserUserAdd;
import "UserDelete.pb.dart" as servicesuserUserDelete;
import "UserGrantRole.pb.dart" as servicesuserUserGrantRole;
import "UserList.pb.dart" as servicesuserUserList;

abstract final class User {
  /// Fully-qualified name of the User service.
  static const name = 'kk_etcd.User';

  static const getUser = connect.Spec(
    '/$name/GetUser',
    connect.StreamType.unary,
    servicesuserGetUser.GetUser_Input.new,
    servicesuserGetUser.GetUser_Output.new,
  );

  static const login = connect.Spec(
    '/$name/Login',
    connect.StreamType.unary,
    servicesuserLogin.Login_Input.new,
    servicesuserLogin.Login_Output.new,
  );

  static const logout = connect.Spec(
    '/$name/Logout',
    connect.StreamType.unary,
    servicesuserLogout.Logout_Input.new,
    servicesuserLogout.Logout_Output.new,
  );

  static const myInfo = connect.Spec(
    '/$name/MyInfo',
    connect.StreamType.unary,
    servicesuserMyInfo.MyInfo_Input.new,
    servicesuserMyInfo.MyInfo_Output.new,
  );

  static const userAdd = connect.Spec(
    '/$name/UserAdd',
    connect.StreamType.unary,
    servicesuserUserAdd.UserAdd_Input.new,
    servicesuserUserAdd.UserAdd_Output.new,
  );

  static const userDelete = connect.Spec(
    '/$name/UserDelete',
    connect.StreamType.unary,
    servicesuserUserDelete.UserDelete_Input.new,
    servicesuserUserDelete.UserDelete_Output.new,
  );

  static const userGrantRole = connect.Spec(
    '/$name/UserGrantRole',
    connect.StreamType.unary,
    servicesuserUserGrantRole.UserGrantRole_Input.new,
    servicesuserUserGrantRole.UserGrantRole_Output.new,
  );

  static const userList = connect.Spec(
    '/$name/UserList',
    connect.StreamType.unary,
    servicesuserUserList.UserList_Input.new,
    servicesuserUserList.UserList_Output.new,
  );
}
