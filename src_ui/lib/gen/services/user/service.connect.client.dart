//
//  Generated code. Do not modify.
//  source: services/user/service.proto
//

import "package:connectrpc/connect.dart" as connect;
import "GetUser.pb.dart" as servicesuserGetUser;
import "service.connect.spec.dart" as specs;
import "Login.pb.dart" as servicesuserLogin;
import "Logout.pb.dart" as servicesuserLogout;
import "MyInfo.pb.dart" as servicesuserMyInfo;
import "UserAdd.pb.dart" as servicesuserUserAdd;
import "UserDelete.pb.dart" as servicesuserUserDelete;
import "UserGrantRole.pb.dart" as servicesuserUserGrantRole;
import "UserList.pb.dart" as servicesuserUserList;

extension type UserClient (connect.Transport _transport) {
  Future<servicesuserGetUser.GetUser_Output> getUser(
    servicesuserGetUser.GetUser_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.User.getUser,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesuserLogin.Login_Output> login(
    servicesuserLogin.Login_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.User.login,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesuserLogout.Logout_Output> logout(
    servicesuserLogout.Logout_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.User.logout,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesuserMyInfo.MyInfo_Output> myInfo(
    servicesuserMyInfo.MyInfo_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.User.myInfo,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesuserUserAdd.UserAdd_Output> userAdd(
    servicesuserUserAdd.UserAdd_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.User.userAdd,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesuserUserDelete.UserDelete_Output> userDelete(
    servicesuserUserDelete.UserDelete_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.User.userDelete,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesuserUserGrantRole.UserGrantRole_Output> userGrantRole(
    servicesuserUserGrantRole.UserGrantRole_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.User.userGrantRole,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }

  Future<servicesuserUserList.UserList_Output> userList(
    servicesuserUserList.UserList_Input input, {
    connect.Headers? headers,
    connect.AbortSignal? signal,
    Function(connect.Headers)? onHeader,
    Function(connect.Headers)? onTrailer,
  }) {
    return connect.Client(_transport).unary(
      specs.User.userList,
      input,
      signal: signal,
      headers: headers,
      onHeader: onHeader,
      onTrailer: onTrailer,
    );
  }
}
