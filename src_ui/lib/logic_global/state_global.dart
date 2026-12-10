import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kk_etcd/gen/models/pb_user_kk_etcd.pb.dart';
import 'package:kk_etcd/page_routes/router_util.dart';
import 'package:kk_etcd/pages/page_user/logic/state_user.dart';
import 'package:kk_etcd/utils/tools/local_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'state_global.g.dart';

class StateGlobal {
  PBUser currentUser = PBUser();

  String serviceHost = '';
  String servicePort = '';

  PageController pageController = PageController();
  int pageIndex = 0;
}

@Riverpod(keepAlive: true)
class Global extends _$Global {
  @override
  StateGlobal build() {
    return StateGlobal();
  }

  Future<void> refreshCurrentUser() async {
    await ref.read(userProvider.notifier).getMyInfo();
  }

  void init() {
    state.serviceHost = LSServiceAddr.getHost() ?? '';
    state.servicePort = LSServiceAddr.getPort().toString();
    ref.notifyListeners();
  }

  Future<void> setServiceHost(String host) async {
    state.serviceHost = host;
    ref.notifyListeners();
  }

  Future<void> setServicePort(String port) async {
    state.servicePort = port;
    ref.notifyListeners();
  }

  Future<void> updateCurrentUser(PBUser info) async {
    state.currentUser = info;
    await LSMyInfo.set(state.currentUser);
    ref.notifyListeners();
  }

  PBUser getCurrentUser() {
    return state.currentUser;
  }

  void resetCurrentUser() {
    state.currentUser = PBUser();
    ref.notifyListeners();
  }

  void initPageController() {
    state.pageController = PageController();
    ref.notifyListeners();
  }

  void disposePageController() {
    state.pageController.dispose();
    ref.notifyListeners();
  }

  void changeDestination(Widget page) {
    // log.info('changeDestination: ${page.toString()}');
    int index = allPages.indexWhere(
      (element) =>
          element.runtimeType.toString() == page.runtimeType.toString(),
    );
    state.pageController.jumpToPage(index);
    state.pageIndex = index;
    ref.notifyListeners();
  }
}
