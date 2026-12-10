import 'package:connectrpc/connect.dart' as connect;
import 'package:kk_etcd/logic_global/state_global.dart';
import 'package:kk_etcd/main.dart';
import 'package:kk_etcd/page_routes/router_util.dart';
import 'package:kk_etcd/utils/tools/tool_navigator.dart';
import 'package:kk_kit/kk_util/log.dart';
import 'package:kk_kit/multi_lang/kk_id/id.dart';
import 'package:kk_kit/kk_widget/kk_snack_bar.dart';
import 'package:cupertino_ui/cupertino_ui.dart';

class ConnectAuthInterceptor {
  connect.Interceptor get interceptor {
    return <I extends Object, O extends Object>(connect.AnyFn<I, O> next) {
      return (connect.Request<I, O> request) async {
        final user = globalProviderContainer
            .read(globalProvider.notifier)
            .getCurrentUser();
        request.headers['UserName'] = user.userName;
        request.headers['Password'] = user.password;
        request.headers['TraceId'] = KKId.genUUID7();

        try {
          return await next(request);
        } on connect.ConnectException catch (error) {
          log.info('Connect error: ${error.code.name} ${error.message}');
          KKSnackBar.error(
            getGlobalCtx(),
            Text('${error.code.name} ${error.message}'),
          );
          if (error.code == connect.Code.unauthenticated) {
            ToolNavigator.toPageLogin();
          }
          rethrow;
        }
      };
    };
  }
}
