import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:kk_etcd/page_routes/router_cfg.dart';
import 'package:kk_etcd/page_routes/router_path.dart';
import 'package:kk_etcd/ui/app_theme.dart';
import 'package:kk_etcd/utils/tools/local_storage.dart';
import 'package:kk_kit/kk_util/log.dart';
import 'package:kk_kit/kk_util/language.dart';
import 'package:kk_kit/kk_util/theme_mode.dart';

import 'l10n/generated/app_localizations.dart';
import 'l10n/l10n.dart';

final globalProviderContainer = ProviderContainer();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  KKLog.initLog();

  await RouterPath.init();
  await LSServiceAddr.init();

  runApp(
    UncontrolledProviderScope(
      container: globalProviderContainer,
      child: const MyApp(),
    ),
  );
}

class MyApp extends ConsumerStatefulWidget {
  const MyApp({super.key});

  @override
  ConsumerState<MyApp> createState() => _MyAppState();
}

class _MyAppState extends ConsumerState<MyApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      routerConfig: RouterCfg.routerConfig,
      onGenerateTitle: (context) {
        if (AppLocalizations.of(context) == null) {
          return "KK ETCD";
        }
        return AppLocalizations.of(context)!.title;
      },
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeAnimationDuration: const Duration(milliseconds: 240),
      localizationsDelegates: L10n.localizationsDelegates(),
      supportedLocales: L10n.supportedLocales(),
      debugShowCheckedModeBanner: false,
      themeMode: ref.watch(kKUThemeModeProvider).currentThemeMode,
      locale: ref.watch(kKULanguageProvider).currentLocale,
    );
  }
}
