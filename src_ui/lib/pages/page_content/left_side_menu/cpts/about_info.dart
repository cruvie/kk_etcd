import 'package:material_ui/material_ui.dart';
import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/ui/app_components.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';

PackageInfo packageInfo = PackageInfo(
  appName: '',
  packageName: '',
  version: '',
  buildNumber: '',
);

Future<void> _initData() async {
  packageInfo = await PackageInfo.fromPlatform();
}

void aboutInfo(BuildContext context) {
  _initData();
  showModalBottomSheet(
    showDragHandle: true,
    context: context,
    isScrollControlled: true,
    builder: (BuildContext context) {
      return Container(
        padding: const EdgeInsets.only(bottom: 10),
        height: MediaQuery.of(context).size.height * 0.6,
        child: ListView(
          children: [
            Center(
              child: AppCard(
                margin: const EdgeInsets.all(10),
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text('App Name: ${packageInfo.appName}'),
                    Text('Version : ${packageInfo.version}'),
                    const Text('BSD 3-Clause License'),
                    TextButton(
                      onPressed: () {
                        launchUrl(
                          Uri.parse("https://github.com/cruvie/kk_etcd"),
                          mode: LaunchMode.externalApplication,
                        );
                      },
                      child: const Text('Homepage'),
                    ),
                  ],
                ),
              ),
            ),
            Center(
              child: AppCard(
                margin: const EdgeInsets.fromLTRB(10, 0, 10, 10),
                padding: const EdgeInsets.all(10),
                child: Column(
                  children: [
                    Text(
                      lTr(context).donate,
                      style: const TextStyle(fontSize: 20),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Text(lTr(context).alipay),
                            Image.asset(
                              'lib/assets/pay/alipay.png',
                              width: 200,
                              height: 200,
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(lTr(context).wechatPay),
                            Image.asset(
                              'lib/assets/pay/wechat.png',
                              width: 200,
                              height: 200,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    },
  );
}
