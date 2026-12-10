import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:kk_etcd/gen/models/pb_user_kk_etcd.pb.dart';
import 'package:kk_etcd/gen/services/user/Login.pb.dart';
import 'package:kk_etcd/l10n/l10n.dart';
import 'package:kk_etcd/logic_global/state_global.dart';
import 'package:kk_etcd/page_routes/router_path.dart';
import 'package:kk_etcd/pages/page_user/logic/state_user.dart';
import 'package:kk_etcd/ui/app_components.dart';
import 'package:kk_etcd/ui/app_theme.dart';
import 'package:kk_etcd/utils/tools/local_storage.dart';
import 'package:material_ui/material_ui.dart';

class PageLogin extends ConsumerStatefulWidget {
  const PageLogin({super.key});

  @override
  ConsumerState<PageLogin> createState() => _PageLoginState();
}

class _PageLoginState extends ConsumerState<PageLogin> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _hostController;
  late final TextEditingController _portController;
  late final TextEditingController _userNameController;
  late final TextEditingController _passwordController;

  bool _showPassword = false;
  bool _isSubmitting = false;

  @override
  void initState() {
    super.initState();
    _hostController = TextEditingController(
      text: LSServiceAddr.getHost() ?? '127.0.0.1',
    );
    _portController = TextEditingController(
      text: (LSServiceAddr.getPort() ?? 2333).toString(),
    );
    _userNameController = TextEditingController(
      text: ref.read(globalProvider).currentUser.userName,
    );
    _passwordController = TextEditingController(
      text: ref.read(globalProvider).currentUser.password,
    );
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(globalProvider.notifier).init();
    });
  }

  @override
  void dispose() {
    _hostController.dispose();
    _portController.dispose();
    _userNameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate() || _isSubmitting) {
      return;
    }

    FocusScope.of(context).unfocus();
    setState(() => _isSubmitting = true);
    try {
      final host = _hostController.text.trim();
      final port = int.parse(_portController.text.trim());
      final userName = _userNameController.text.trim();
      final password = _passwordController.text;

      await LSServiceAddr.set(host, port);
      await ref
          .read(globalProvider.notifier)
          .updateCurrentUser(PBUser(userName: userName, password: password));

      final success = await ref
          .read(userProvider.notifier)
          .login(Login_Input(userName: userName, password: password), ref);
      if (mounted && success) {
        context.go(RouterPath.pageHome);
      }
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: SizedBox.expand(
        child: DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: isDark
                  ? const [
                      AppPalette.darkBackground,
                      Color(0xFF0C1B31),
                      Color(0xFF0A1526),
                    ]
                  : const [
                      Color(0xFFF8FAFF),
                      Color(0xFFEFF4FF),
                      Color(0xFFF7FBFA),
                    ],
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              const Positioned(
                top: -120,
                right: -80,
                child: _GlowOrb(size: 420, color: Color(0x443B82F6)),
              ),
              const Positioned(
                bottom: -180,
                left: -120,
                child: _GlowOrb(size: 460, color: Color(0x3314B8A6)),
              ),
              SafeArea(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final isWide = constraints.maxWidth >= 960;
                    final content = isWide
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 6,
                                child: _BrandPanel(isWide: true),
                              ),
                              const SizedBox(width: 48),
                              Expanded(
                                flex: 4,
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: ConstrainedBox(
                                    constraints: const BoxConstraints(
                                      maxWidth: 460,
                                    ),
                                    child: _buildLoginCard(context),
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              _BrandPanel(isWide: false),
                              const SizedBox(height: 28),
                              ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 460,
                                ),
                                child: _buildLoginCard(context),
                              ),
                            ],
                          );

                    return SingleChildScrollView(
                      padding: EdgeInsets.symmetric(
                        horizontal: isWide ? 64 : 22,
                        vertical: isWide ? 40 : 28,
                      ),
                      child: Center(
                        child: ConstrainedBox(
                          constraints: const BoxConstraints(maxWidth: 1180),
                          child: content,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLoginCard(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    return AppCard(
      padding: const EdgeInsets.all(32),
      borderRadius: BorderRadius.circular(28),
      child: Form(
        key: _formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          lTr(context).loginCardTitle,
                          style: theme.textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          lTr(context).loginCardSubtitle,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  AppLanguageMenu(
                    onChanged: () {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        _formKey.currentState?.validate();
                      });
                    },
                  ),
                  const AppThemeToggle(),
                ],
              ),
              const SizedBox(height: 28),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: TextFormField(
                      controller: _hostController,
                      textInputAction: TextInputAction.next,
                      autofillHints: const [AutofillHints.url],
                      decoration: InputDecoration(
                        labelText: lTr(context).serverAddress,
                        hintText: '127.0.0.1',
                        prefixIcon: const Icon(Icons.dns_outlined),
                      ),
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return lTr(context).serverAddress;
                        }
                        return null;
                      },
                      onChanged: (value) {
                        ref.read(globalProvider.notifier).setServiceHost(value);
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: TextFormField(
                      controller: _portController,
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.number,
                      autofillHints: const [AutofillHints.url],
                      decoration: InputDecoration(
                        labelText: lTr(context).serverPort,
                        hintText: '2333',
                        prefixIcon: const Icon(Icons.numbers_outlined),
                      ),
                      validator: (value) {
                        final port = int.tryParse(value?.trim() ?? '');
                        if (port == null || port < 1 || port > 65535) {
                          return lTr(context).serverPort;
                        }
                        return null;
                      },
                      onChanged: (value) {
                        ref.read(globalProvider.notifier).setServicePort(value);
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _userNameController,
                textInputAction: TextInputAction.next,
                autofillHints: const [AutofillHints.username],
                decoration: InputDecoration(
                  labelText: lTr(context).username,
                  hintText: lTr(context).enterUsername,
                  prefixIcon: const Icon(Icons.person_outline),
                ),
                validator: (value) {
                  if (value == null || value.trim().isEmpty) {
                    return lTr(context).enterUsername;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _passwordController,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.password],
                obscureText: !_showPassword,
                onFieldSubmitted: (_) => _submit(),
                decoration: InputDecoration(
                  labelText: lTr(context).password,
                  hintText: lTr(context).enterPassword,
                  prefixIcon: const Icon(Icons.lock_outline),
                  suffixIcon: IconButton(
                    onPressed: () {
                      setState(() => _showPassword = !_showPassword);
                    },
                    icon: Icon(
                      _showPassword
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                    ),
                  ),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return lTr(context).enterPassword;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.07),
                  borderRadius: BorderRadius.circular(13),
                  border: Border.all(
                    color: scheme.primary.withValues(alpha: 0.12),
                  ),
                ),
                child: Row(
                  children: [
                    Icon(Icons.link, size: 17, color: scheme.primary),
                    const SizedBox(width: 9),
                    Expanded(
                      child: Text(
                        '${_hostController.text.trim().isEmpty ? "127.0.0.1" : _hostController.text.trim()}:${_portController.text.trim().isEmpty ? "2333" : _portController.text.trim()}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: scheme.primary,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              FilledButton.icon(
                onPressed: _isSubmitting ? null : _submit,
                icon: _isSubmitting
                    ? SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: scheme.onPrimary,
                        ),
                      )
                    : const Icon(Icons.arrow_forward_rounded),
                label: Text(lTr(context).login),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                ),
              ),
              const SizedBox(height: 8),
              TextButton(
                onPressed: () async {
                  await LSManager.resetAllInfo();
                  if (!context.mounted) {
                    return;
                  }
                  _hostController.text = '127.0.0.1';
                  _portController.text = '2333';
                  _userNameController.clear();
                  _passwordController.clear();
                  AppSnackBar.ok(context, Text(lTr(context).successMsg));
                },
                child: Text(lTr(context).clearLocalData),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _BrandPanel extends StatelessWidget {
  const _BrandPanel({required this.isWide});

  final bool isWide;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final titleStyle = isWide
        ? theme.textTheme.displaySmall
        : theme.textTheme.headlineMedium;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: isWide ? 32 : 0),
      child: Column(
        crossAxisAlignment: isWide
            ? CrossAxisAlignment.start
            : CrossAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 64,
                height: 64,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: scheme.outlineVariant),
                  boxShadow: [
                    BoxShadow(
                      color: scheme.primary.withValues(alpha: 0.12),
                      blurRadius: 28,
                      offset: const Offset(0, 12),
                    ),
                  ],
                ),
                child: Image.asset('lib/assets/logo.png'),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lTr(context).title,
                    style: theme.textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    lTr(context).loginEyebrow,
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: scheme.primary,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.4,
                    ),
                  ),
                ],
              ),
            ],
          ),
          SizedBox(height: isWide ? 52 : 30),
          Text(
            lTr(context).loginHeadline,
            textAlign: isWide ? TextAlign.start : TextAlign.center,
            style: titleStyle,
          ),
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Text(
              lTr(context).loginDescription,
              textAlign: isWide ? TextAlign.start : TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                color: scheme.onSurfaceVariant,
                height: 1.65,
              ),
            ),
          ),
          SizedBox(height: isWide ? 34 : 22),
          Wrap(
            alignment: isWide ? WrapAlignment.start : WrapAlignment.center,
            spacing: 10,
            runSpacing: 10,
            children: [
              _FeaturePill(
                icon: Icons.shield_outlined,
                label: lTr(context).secureAccess,
              ),
              _FeaturePill(
                icon: Icons.bolt_outlined,
                label: lTr(context).realTimeControl,
              ),
              _FeaturePill(
                icon: Icons.dashboard_customize_outlined,
                label: lTr(context).unifiedWorkspace,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _FeaturePill extends StatelessWidget {
  const _FeaturePill({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: theme.colorScheme.outlineVariant),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.size, required this.color});

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(colors: [color, color.withValues(alpha: 0)]),
        ),
      ),
    );
  }
}
