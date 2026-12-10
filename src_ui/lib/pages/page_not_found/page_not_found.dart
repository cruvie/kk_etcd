import 'package:material_ui/material_ui.dart';
import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_kit/kk_widget/kk_back_button.dart';

class PageNotFound extends StatelessWidget {
  const PageNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(lTr(context).pageError),
        leading: const KKBackButton(),
      ),
      body: Center(
        child: Text(lTr(context).pageError),
      ),
    );
  }
}
