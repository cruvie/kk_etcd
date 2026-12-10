import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kk_etcd/pages/page_content/left_side_menu/left_side_menu.dart';
import 'package:kk_etcd/pages/page_content/right_main_content/right_main_content.dart';
import 'package:kk_etcd/ui/app_theme.dart';
import 'package:material_ui/material_ui.dart';

class PageContent extends ConsumerStatefulWidget {
  const PageContent({super.key});

  @override
  ConsumerState<PageContent> createState() => _PageContentState();
}

class _PageContentState extends ConsumerState<PageContent> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      key: _scaffoldKey,
      drawerEnableOpenDragGesture: false,
      drawer: Drawer(
        width: 300,
        backgroundColor: theme.colorScheme.surface,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(right: Radius.circular(28)),
        ),
        child: LeftSideMenu(
          onNavigate: () => _scaffoldKey.currentState?.closeDrawer(),
        ),
      ),
      body: DecoratedBox(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: isDark
                ? const [
                    AppPalette.darkBackground,
                    Color(0xFF09172A),
                    Color(0xFF07131F),
                  ]
                : const [
                    Color(0xFFF7F9FD),
                    Color(0xFFF1F5FC),
                    Color(0xFFF7FBFA),
                  ],
          ),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isDesktop = constraints.maxWidth >= 1040;
            if (isDesktop) {
              return Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const SizedBox(width: 276, child: LeftSideMenu()),
                    const SizedBox(width: 16),
                    Expanded(child: RightMainContent()),
                  ],
                ),
              );
            }

            return Padding(
              padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
              child: RightMainContent(
                onMenuPressed: () => _scaffoldKey.currentState?.openDrawer(),
              ),
            );
          },
        ),
      ),
    );
  }
}
