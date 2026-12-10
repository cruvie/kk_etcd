import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kk_etcd/gen/services/user/Logout.pb.dart';
import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/logic_global/state_global.dart';
import 'package:kk_etcd/pages/page_backup/view/page_backup.dart';
import 'package:kk_etcd/pages/page_kv/view/page_add_kv/page_add_kv.dart';
import 'package:kk_etcd/pages/page_kv/view/page_kv.dart';
import 'package:kk_etcd/pages/page_role/view/page_add_role/page_add_role.dart';
import 'package:kk_etcd/pages/page_role/view/page_role.dart';
import 'package:kk_etcd/pages/page_service/view/page_service.dart';
import 'package:kk_etcd/pages/page_user/logic/state_user.dart';
import 'package:kk_etcd/pages/page_user/view/page_add_user/page_add_user.dart';
import 'package:kk_etcd/pages/page_user/view/page_user.dart';
import 'package:kk_etcd/ui/app_components.dart';
import 'package:kk_etcd/utils/tools/local_storage.dart';
import 'package:kk_etcd/utils/tools/tool_navigator.dart';
import 'package:material_ui/material_ui.dart';

import 'cpts/about_info.dart';

class LeftSideMenu extends ConsumerWidget {
  const LeftSideMenu({super.key, this.onNavigate});

  final VoidCallback? onNavigate;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final pageIndex = ref.watch(globalProvider).pageIndex;
    final user = ref.watch(globalProvider).currentUser;

    void navigate(Widget page) {
      ref.read(globalProvider.notifier).changeDestination(page);
      onNavigate?.call();
    }

    return AppCard(
      padding: EdgeInsets.zero,
      borderRadius: BorderRadius.circular(24),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 18, 14, 16),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Image.asset('lib/assets/logo.png'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        lTr(context).title,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                          letterSpacing: -0.2,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            lTr(context).loginEyebrow,
                            maxLines: 1,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const AppLanguageMenu(),
                const AppThemeToggle(),
              ],
            ),
          ),
          Divider(color: scheme.outlineVariant),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(12, 16, 12, 14),
              children: [
                _SectionLabel(label: lTr(context).operations),
                _NavItem(
                  icon: Icons.hub_outlined,
                  label: lTr(context).pageServer,
                  selected: pageIndex == 0,
                  onTap: () => navigate(const PageService()),
                ),
                _NavItem(
                  icon: Icons.key_outlined,
                  label: lTr(context).pageKV,
                  selected: pageIndex == 1 || pageIndex == 2,
                  onTap: () => navigate(const PageKV()),
                  addTooltip: lTr(context).pageAddKV,
                  onAdd: () => navigate(const PageAddKV()),
                ),
                _NavItem(
                  icon: Icons.cloud_upload_outlined,
                  label: lTr(context).pageBackup,
                  selected: pageIndex == 7,
                  onTap: () => navigate(const PageBackup()),
                ),
                const SizedBox(height: 18),
                _SectionLabel(label: lTr(context).accessControl),
                _NavItem(
                  icon: Icons.group_outlined,
                  label: lTr(context).pageUser,
                  selected: pageIndex == 3 || pageIndex == 4,
                  onTap: () => navigate(const PageUser()),
                  addTooltip: lTr(context).pageAddUser,
                  onAdd: () => navigate(const PageAddUser()),
                ),
                _NavItem(
                  icon: Icons.admin_panel_settings_outlined,
                  label: lTr(context).pageRole,
                  selected: pageIndex == 5 || pageIndex == 6,
                  onTap: () => navigate(const PageRole()),
                  addTooltip: lTr(context).pageAddRole,
                  onAdd: () => navigate(const PageAddRole()),
                ),
              ],
            ),
          ),
          Divider(color: scheme.outlineVariant),
          Padding(
            padding: const EdgeInsets.all(14),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: scheme.primary.withValues(alpha: 0.07),
                borderRadius: BorderRadius.circular(17),
                border: Border.all(
                  color: scheme.primary.withValues(alpha: 0.1),
                ),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 20,
                    backgroundColor: scheme.primary,
                    foregroundColor: scheme.onPrimary,
                    child: Text(
                      user.userName.isEmpty
                          ? '?'
                          : user.userName.characters.first.toUpperCase(),
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: scheme.onPrimary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          user.userName,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelLarge,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          user.roles.isEmpty
                              ? lTr(context).connected
                              : user.roles.join(', '),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: lTr(context).about,
                    onPressed: () => aboutInfo(context),
                    icon: const Icon(Icons.info_outline, size: 19),
                  ),
                  IconButton(
                    tooltip: lTr(context).logout,
                    onPressed: () async {
                      await ref
                          .read(userProvider.notifier)
                          .logout(Logout_Input());
                      await LSAuthorizationToken.remove();
                      LSMyInfo.remove();
                      ref.read(globalProvider.notifier).resetCurrentUser();
                      ToolNavigator.toPageLogin();
                    },
                    icon: const Icon(Icons.logout_outlined, size: 19),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 2, 12, 8),
      child: Text(
        label.toUpperCase(),
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w700,
          letterSpacing: 1.1,
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
    this.onAdd,
    this.addTooltip,
  });

  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;
  final VoidCallback? onAdd;
  final String? addTooltip;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 4),
      child: Material(
        color: selected
            ? scheme.primary.withValues(alpha: 0.11)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(13),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(13),
          child: Container(
            height: 46,
            padding: const EdgeInsets.only(left: 12, right: 5),
            decoration: BoxDecoration(
              border: selected
                  ? Border.all(color: scheme.primary.withValues(alpha: 0.14))
                  : null,
              borderRadius: BorderRadius.circular(13),
            ),
            child: Row(
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: selected ? scheme.primary : scheme.onSurfaceVariant,
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.labelLarge?.copyWith(
                      color: selected ? scheme.primary : scheme.onSurface,
                      fontWeight: selected ? FontWeight.w700 : FontWeight.w600,
                    ),
                  ),
                ),
                if (onAdd != null)
                  IconButton(
                    tooltip: addTooltip,
                    onPressed: onAdd,
                    icon: Icon(
                      Icons.add_rounded,
                      size: 18,
                      color: selected
                          ? scheme.primary
                          : scheme.onSurfaceVariant,
                    ),
                    style: IconButton.styleFrom(
                      minimumSize: const Size(32, 32),
                      maximumSize: const Size(32, 32),
                      padding: EdgeInsets.zero,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
