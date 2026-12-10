import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:kk_etcd/pages/page_content/page_content.dart';
import 'package:kk_kit/kk_util/language.dart';
import 'package:kk_kit/kk_util/theme_mode.dart';


class PageHome extends ConsumerStatefulWidget {
  const PageHome({super.key});

  @override
  ConsumerState<PageHome> createState() => _PageHomeState();
}

class _PageHomeState extends ConsumerState<PageHome> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      ///设置语言
      ref
          .read(kKULanguageProvider.notifier)
          .changeLang(await StateKKLanguage.getLocale());

      ///设置主题模式
      ref
          .read(kKUThemeModeProvider.notifier)
          .changeThemeMode(await StateKKThemeMode.getThemeMode());
    });
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Column(
        children: [
          Expanded(
            child: PageContent(),
          ),
        ],
      ),
    );
  }
}
