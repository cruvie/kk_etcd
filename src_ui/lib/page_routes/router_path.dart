import 'package:kk_etcd/logic_global/global_tool.dart';
import 'package:kk_etcd/utils/tools/local_storage.dart';

class RouterPath {
  static late String pageInit;

  /// Initializes the first route.
  static Future<void> init() async {
    // Load the current user before initializing routes. This also ensures reconnects can use credentials.
    bool userOK = await GlobalTool.loadLoginUser();
    bool addrOK =
        LSServiceAddr.getHost() != null && LSServiceAddr.getPort() != 0;

    // Unauthenticated users do not require further initialization; route guards handle the rest.
    if (userOK && addrOK) {
      pageInit = pageHome;
    } else {
      pageInit = pageLogin;
    }
  }

  ///page_home
  static const String pageHome = '/pageHome';

  ///page_index
  static const String pageLogin = '/pageLogin';

  ///page_not_found
  static const String pageNotFound = '/pageNotFound';
}
