import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/logic_global/state_global.dart';
import 'package:kk_etcd/page_routes/router_util.dart';
import 'package:kk_etcd/ui/app_components.dart';
import 'package:material_ui/material_ui.dart';

class RightMainContent extends ConsumerWidget {
  const RightMainContent({super.key, this.onMenuPressed});

  final VoidCallback? onMenuPressed;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final global = ref.watch(globalProvider);
    final pageIndex = global.pageIndex.clamp(0, allPages.length - 1);
    final meta = _pageMeta(context, pageIndex);
    final isCompact = MediaQuery.sizeOf(context).width < 760;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(8, 6, 8, 16),
          child: Row(
            children: [
              if (onMenuPressed != null) ...[
                IconButton(
                  tooltip: lTr(context).workspace,
                  onPressed: onMenuPressed,
                  icon: const Icon(Icons.menu_rounded),
                ),
                const SizedBox(width: 2),
              ],
              AppIconBadge(icon: meta.icon, size: 46),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      meta.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      lTr(context).workspaceSubtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (!isCompact) ...[
                const SizedBox(width: 16),
                AppStatusPill(label: lTr(context).connected),
              ],
            ],
          ),
        ),
        Expanded(
          child: AppCard(
            padding: EdgeInsets.zero,
            borderRadius: BorderRadius.circular(24),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: Theme(
                data: theme.copyWith(
                  scaffoldBackgroundColor: Colors.transparent,
                ),
                child: PageView(
                  controller: global.pageController,
                  physics: const NeverScrollableScrollPhysics(),
                  children: [
                    for (final page in allPages)
                      Padding(padding: const EdgeInsets.all(16), child: page),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  ({String title, IconData icon}) _pageMeta(
    BuildContext context,
    int pageIndex,
  ) {
    return switch (pageIndex) {
      0 => (title: lTr(context).pageServer, icon: Icons.hub_outlined),
      1 => (title: lTr(context).pageKV, icon: Icons.key_outlined),
      2 => (title: lTr(context).pageAddKV, icon: Icons.add_box_outlined),
      3 => (title: lTr(context).pageUser, icon: Icons.group_outlined),
      4 => (
        title: lTr(context).pageAddUser,
        icon: Icons.person_add_alt_1_outlined,
      ),
      5 => (
        title: lTr(context).pageRole,
        icon: Icons.admin_panel_settings_outlined,
      ),
      6 => (
        title: lTr(context).pageAddRole,
        icon: Icons.manage_accounts_outlined,
      ),
      7 => (title: lTr(context).pageBackup, icon: Icons.cloud_upload_outlined),
      _ => (
        title: lTr(context).workspace,
        icon: Icons.space_dashboard_outlined,
      ),
    };
  }
}
