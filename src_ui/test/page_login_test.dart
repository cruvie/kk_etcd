import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/pages/page_index/view/page_login.dart';
import 'package:kk_etcd/ui/app_components.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('登录页支持语言和主题切换', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        child: MaterialApp(
          locale: const Locale('en'),
          localizationsDelegates: L10n.localizationsDelegates(),
          supportedLocales: L10n.supportedLocales(),
          home: const PageLogin(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Welcome back'), findsOneWidget);
    expect(find.byType(AppLanguageMenu), findsOneWidget);
    expect(find.byType(AppThemeToggle), findsOneWidget);
  });
}
