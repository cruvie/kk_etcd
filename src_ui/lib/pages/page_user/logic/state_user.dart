import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kk_etcd/gen/services/user/Login.pb.dart';
import 'package:kk_etcd/gen/services/user/Logout.pb.dart';
import 'package:kk_etcd/gen/services/user/MyInfo.pb.dart';
import 'package:kk_etcd/gen/services/user/UserAdd.pb.dart';
import 'package:kk_etcd/gen/services/user/UserDelete.pb.dart';
import 'package:kk_etcd/gen/services/user/UserGrantRole.pb.dart';
import 'package:kk_etcd/gen/services/user/UserList.pb.dart';
import 'package:kk_etcd/gen/models/pb_user_kk_etcd.pb.dart';
import 'package:kk_etcd/logic_global/state_global.dart';
import 'package:kk_etcd/page_routes/router_path.dart';
import 'package:kk_etcd/page_routes/router_util.dart';
import 'package:kk_etcd/utils/connect/client.dart';
import 'package:kk_etcd/utils/tools/local_storage.dart';

import 'package:kk_kit/kk_util/log.dart';
import 'package:kk_etcd/ui/app_components.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'state_user.g.dart';

class StateUser {
  PBListUser pbListUser = PBListUser();
}

@riverpod
class User extends _$User {
  @override
  StateUser build() {
    return StateUser();
  }

  Future<bool> login(Login_Input param, WidgetRef ref) async {
    bool result = false;
    try {
      Login_Output resp = await userClientStub.login(param);
      await LSAuthorizationToken.set(resp.token);
      await ref.read(globalProvider.notifier).refreshCurrentUser();
      await RouterPath.init();
      result = true;
    } catch (e) {
      log.info("login $e");
      result = false;
    }
    return result;
  }

  Future<bool> logout(Logout_Input param) async {
    bool result = false;
    try {
      await userClientStub.logout(param);
      result = true;
    } catch (e) {
      log.info("logout $e");
      result = false;
    }
    return result;
  }

  Future<bool> getMyInfo() async {
    bool hasData = false;
    try {
      MyInfo_Output resp = await userClientStub.myInfo(MyInfo_Input());
      await ref
          .read(globalProvider.notifier)
          .updateCurrentUser(
            PBUser(
              userName: resp.userName,
              password: ref.watch(globalProvider).currentUser.password,
              roles: resp.roles,
            ),
          );
      hasData = true;
    } catch (e) {
      log.info("getMyInfo $e");
      hasData = false;
    }
    return hasData;
  }

  Future<bool> userList() async {
    bool finished = false;
    try {
      UserList_Output resp = await userClientStub.userList(UserList_Input());
      state.pbListUser.clear();
      state.pbListUser.listUser.addAll(resp.listUser.listUser);
      ref.notifyListeners();
      finished = true;
    } catch (e) {
      log.info("userList $e");
      finished = false;
    }
    return finished;
  }

  Future<bool> userAdd(UserAdd_Input param) async {
    bool finished = false;
    try {
      await userClientStub.userAdd(param);
      AppSnackBar.ok(getGlobalCtx(), const Text('add success'));
      finished = true;
    } catch (e) {
      log.info("userAdd $e");
      AppSnackBar.error(getGlobalCtx(), const Text('add error'));
      finished = false;
    }
    return finished;
  }

  Future<void> userDelete(UserDelete_Input param) async {
    try {
      await userClientStub.userDelete(param);
      AppSnackBar.ok(getGlobalCtx(), const Text('delete success'));
      state.pbListUser.listUser.removeWhere(
        (element) => element.userName == param.userName,
      );
      ref.notifyListeners();
    } catch (e) {
      log.info("userDelete $e");
    }
  }

  Future<bool> userGrantRole(UserGrantRole_Input param) async {
    bool finished = false;
    try {
      await userClientStub.userGrantRole(param);
      AppSnackBar.ok(getGlobalCtx(), const Text('grant success'));
      await userList();
      ref.notifyListeners();
      finished = true;
    } catch (e) {
      log.info("userGrantRole $e");
      AppSnackBar.error(getGlobalCtx(), const Text('grant error'));
      finished = false;
    }
    return finished;
  }
}
