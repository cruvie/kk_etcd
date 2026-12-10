import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/l10n/language_map.dart';
import 'package:kk_etcd/ui/app_theme.dart';
import 'package:kk_kit/kk_util/language.dart';
import 'package:kk_kit/kk_util/theme_mode.dart';
import 'package:material_ui/material_ui.dart';

class AppCard extends StatelessWidget {
  const AppCard({
    super.key,
    required this.child,
    this.margin = EdgeInsets.zero,
    this.padding = const EdgeInsets.all(20),
    this.borderRadius = const BorderRadius.all(Radius.circular(20)),
    this.color,
  });

  final Widget child;
  final EdgeInsetsGeometry margin;
  final EdgeInsetsGeometry padding;
  final BorderRadiusGeometry borderRadius;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;
    return Container(
      margin: margin,
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? scheme.surface,
        borderRadius: borderRadius,
        border: Border.all(
          color: scheme.outlineVariant.withValues(alpha: isDark ? 0.85 : 1),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.16 : 0.045),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

class AppIconBadge extends StatelessWidget {
  const AppIconBadge({
    super.key,
    required this.icon,
    this.size = 44,
    this.color,
    this.foregroundColor,
  });

  final IconData icon;
  final double size;
  final Color? color;
  final Color? foregroundColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final background = color ?? scheme.primary.withValues(alpha: 0.12);
    final foreground = foregroundColor ?? scheme.primary;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(size * 0.32),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: size * 0.48, color: foreground),
    );
  }
}

class AppStatusPill extends StatelessWidget {
  const AppStatusPill({
    super.key,
    required this.label,
    this.color = const Color(0xFF22C55E),
    this.icon,
  });

  final String label;
  final Color color;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null)
            Icon(icon, size: 15, color: color)
          else
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
          const SizedBox(width: 8),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: color,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

class AppTag extends StatelessWidget {
  const AppTag({super.key, required this.label, this.color});

  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final tagColor = color ?? scheme.primary;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: tagColor.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: tagColor.withValues(alpha: 0.14)),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall
            ?.copyWith(color: tagColor, fontWeight: FontWeight.w700),
      ),
    );
  }
}

class AppDataTable extends StatelessWidget {
  const AppDataTable({
    super.key,
    required this.columns,
    required this.rows,
    this.emptyIcon = Icons.inbox_outlined,
    this.emptyTitle,
    this.emptyDescription,
  });

  final List<DataColumn> columns;
  final List<DataRow> rows;
  final IconData emptyIcon;
  final String? emptyTitle;
  final String? emptyDescription;

  @override
  Widget build(BuildContext context) {
    if (rows.isEmpty) {
      return AppEmptyState(
        icon: emptyIcon,
        title: emptyTitle ?? lTr(context).noData,
        description: emptyDescription,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        return Scrollbar(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: ConstrainedBox(
              constraints: BoxConstraints(minWidth: constraints.maxWidth),
              child: DataTable(columns: columns, rows: rows),
            ),
          ),
        );
      },
    );
  }
}

class AppTableAction extends StatelessWidget {
  const AppTableAction({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.danger = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool danger;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final color = danger ? scheme.error : scheme.primary;
    final style = TextButton.styleFrom(
      foregroundColor: color,
      minimumSize: const Size(0, 36),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
    );
    if (icon == null) {
      return TextButton(onPressed: onPressed, style: style, child: Text(label));
    }
    return TextButton.icon(
      onPressed: onPressed,
      style: style,
      icon: Icon(icon, size: 17),
      label: Text(label),
    );
  }
}

class AppPageIntro extends StatelessWidget {
  const AppPageIntro({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    this.actions = const [],
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Row(
      children: [
        AppIconBadge(icon: icon, size: 48),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(title, style: theme.textTheme.titleLarge),
              const SizedBox(height: 4),
              Text(
                subtitle,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        if (actions.isNotEmpty) ...[
          const SizedBox(width: 16),
          Wrap(spacing: 8, children: actions),
        ],
      ],
    );
  }
}

class AppEmptyState extends StatelessWidget {
  const AppEmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.description,
  });

  final IconData icon;
  final String title;
  final String? description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AppIconBadge(icon: icon, size: 64),
            const SizedBox(height: 18),
            Text(title, style: theme.textTheme.titleMedium),
            if (description != null) ...[
              const SizedBox(height: 8),
              Text(
                description!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class AppThemeToggle extends ConsumerWidget {
  const AppThemeToggle({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return IconButton(
      tooltip: isDark ? 'Light mode' : 'Dark mode',
      onPressed: () {
        ref
            .read(kKUThemeModeProvider.notifier)
            .changeThemeMode(isDark ? ThemeMode.light : ThemeMode.dark);
      },
      icon: Icon(
        isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
        color: isDark ? AppPalette.warning : AppPalette.primaryDeep,
      ),
    );
  }
}

class AppLanguageMenu extends ConsumerWidget {
  const AppLanguageMenu({super.key, this.onChanged});

  final VoidCallback? onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentLocale = ref.watch(kKULanguageProvider).currentLocale;
    return PopupMenuButton<Locale>(
      tooltip: lTr(context).language,
      onSelected: (locale) {
        ref.read(kKULanguageProvider.notifier).changeLang(locale);
        onChanged?.call();
      },
      itemBuilder: (context) {
        return [
          for (final entry in LanguageMap.languageMap.entries)
            PopupMenuItem<Locale>(
              value: Locale(entry.value.keys.first, entry.value.values.first),
              child: Row(
                children: [
                  Expanded(child: Text(entry.key)),
                  if (entry.value.keys.first == currentLocale.languageCode)
                    Icon(
                      Icons.check_rounded,
                      size: 18,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                ],
              ),
            ),
        ];
      },
      icon: const Icon(Icons.language_outlined),
    );
  }
}

class AppAlertDialog extends StatelessWidget {
  const AppAlertDialog({
    super.key,
    this.title = const Icon(Icons.help_outline, color: AppPalette.warning),
    this.cancelFunc,
    this.content,
    required this.confirmFunc,
  });

  final Widget? title;
  final Widget? content;
  final Future<bool> Function()? cancelFunc;
  final Future<bool> Function() confirmFunc;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      scrollable: true,
      title: title,
      content: content,
      actions: [
        OutlinedButton(
          onPressed: () async {
            if (cancelFunc != null) {
              final ok = await cancelFunc!();
              if (ok && context.mounted) {
                Navigator.of(context).pop();
              }
            } else {
              Navigator.of(context).pop();
            }
          },
          child: const Text('CANCEL'),
        ),
        FilledButton(
          onPressed: () async {
            final ok = await confirmFunc();
            if (ok && context.mounted) {
              Navigator.of(context).pop();
            }
          },
          child: const Text('OK'),
        ),
      ],
    );
  }
}

void showAppDialog(BuildContext context, Widget dialog) {
  showDialog<void>(context: context, builder: (context) => dialog);
}

abstract final class AppSnackBar {
  static void ok(
    BuildContext context,
    Widget content, {
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 2),
  }) {
    _show(
      context,
      content,
      icon: Icons.check_circle_outline,
      color: const Color(0xFF22C55E),
      action: action,
      duration: duration,
    );
  }

  static void warn(
    BuildContext context,
    Widget content, {
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 3),
  }) {
    _show(
      context,
      content,
      icon: Icons.warning_amber_outlined,
      color: AppPalette.warning,
      action: action,
      duration: duration,
    );
  }

  static void error(
    BuildContext context,
    Widget content, {
    SnackBarAction? action,
    Duration duration = const Duration(seconds: 4),
  }) {
    _show(
      context,
      content,
      icon: Icons.error_outline,
      color: AppPalette.danger,
      action: action,
      duration: duration,
    );
  }

  static void _show(
    BuildContext context,
    Widget content, {
    required IconData icon,
    required Color color,
    required Duration duration,
    SnackBarAction? action,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        showCloseIcon: true,
        closeIconColor: Colors.white70,
        action: action,
        duration: duration,
        content: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 10),
            Expanded(child: content),
          ],
        ),
      ),
    );
  }
}
