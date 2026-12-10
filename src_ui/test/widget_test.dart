import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kk_etcd/l10n/generated/app_localizations.dart';
import 'package:kk_etcd/pages/page_not_found/page_not_found.dart';

void main() {
  testWidgets('error page renders successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      MaterialApp(
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: const PageNotFound(),
      ),
    );

    expect(find.byType(PageNotFound), findsOneWidget);
    expect(find.text('Page error'), findsWidgets);
  });
}
