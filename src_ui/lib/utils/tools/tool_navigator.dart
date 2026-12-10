import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:kk_etcd/page_routes/router_path.dart';
import 'package:kk_etcd/page_routes/router_util.dart';

// Regular widget pages use Navigator.push because GoRouter makes argument passing cumbersome.
class ToolNavigator {
  static void toPageLogin() {
    if (getCurrentRoute() == RouterPath.pageLogin) {
      return;
    }
    getGlobalCtx().replace(RouterPath.pageLogin);
  }

  static void push(BuildContext context, Widget page) {
    // Navigator.of(context).push(MaterialPageRoute(builder: (context) {
    //   return UserHomepage(
    //       userId: momentVO.userId!,
    //       avatar: momentVO.avatar ?? '');
    // }));
    Navigator.push(context, MaterialPageRoute(builder: (context) => page));
  }

  static void unFocus(BuildContext context) {
    // Clear focus from the current page before navigating.
    FocusScope.of(context).unfocus();
  }
}
