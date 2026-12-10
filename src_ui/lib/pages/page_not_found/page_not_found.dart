import 'package:go_router/go_router.dart';
import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/ui/app_components.dart';
import 'package:material_ui/material_ui.dart';

class PageNotFound extends StatelessWidget {
  const PageNotFound({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 420),
          child: AppCard(
            padding: const EdgeInsets.all(36),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const AppIconBadge(icon: Icons.explore_off_outlined, size: 72),
                const SizedBox(height: 22),
                Text(
                  lTr(context).pageError,
                  style: theme.textTheme.headlineSmall,
                ),
                const SizedBox(height: 10),
                Text(
                  lTr(context).workspaceSubtitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 24),
                FilledButton.icon(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: Text(lTr(context).buttonOK),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
