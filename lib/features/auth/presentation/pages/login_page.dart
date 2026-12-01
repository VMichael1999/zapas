import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/router/app_routes.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/widgets/shoe_painter.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:zapas/features/catalog/data/datasources/catalog_local_datasource.dart';
import 'package:zapas/features/catalog/presentation/bloc/catalog_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage>
    with SingleTickerProviderStateMixin {
  late final TextEditingController _nameController;
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;
  late final AnimationController _sheetController;
  bool _obscurePassword = true;

  @override
  void initState() {
    super.initState();
    final user = context.read<AuthBloc>().state.user;
    _nameController = TextEditingController(text: user.name);
    _emailController = TextEditingController(text: user.email);
    _passwordController = TextEditingController(text: 'zapas2026');
    _sheetController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    )..forward();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _sheetController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final reduce = context.reduceMotion;
    final catalogColorways = context.watch<CatalogBloc>().state.colorways;
    final redColorway = catalogColorways['rojo'] ??
        CatalogLocalDataSourceImpl.demoColorways['rojo']!;

    return BlocConsumer<AuthBloc, AuthState>(
      listenWhen: (prev, curr) => prev.status != curr.status,
      listener: (context, state) {
        if (state.status == AuthStatus.authenticated) {
          ZToast.show(context, l10n.welcomeUser(state.user.name));
          context.go(AppRoutes.home);
        } else if (state.status == AuthStatus.guest) {
          context.go(AppRoutes.home);
        }
      },
      builder: (context, state) {
        final isRegister = state.mode == AuthFormMode.register;
        final bottomPad = MediaQuery.paddingOf(context).bottom;
        final screenHeight = MediaQuery.sizeOf(context).height;

        final sheetWidget = Container(
          constraints: BoxConstraints(
            minHeight: (screenHeight * 0.65).clamp(500.0, 620.0),
            maxHeight: screenHeight * 0.78,
          ),
          width: double.infinity,
          decoration: BoxDecoration(
            color: ZColors.loginSheet,
            borderRadius: const BorderRadius.vertical(
              top: Radius.circular(ZRadius.loginSheet),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.6),
                blurRadius: 50,
                spreadRadius: -20,
                offset: const Offset(0, -24),
              ),
            ],
          ),
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(24, 16, 24, bottomPad + 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Segmentado Ingresar / Crear cuenta
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    color: ZColors.loginSegmentBg,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: _SegmentButton(
                          label: l10n.signIn,
                          selected: !isRegister,
                          onTap: () => context
                              .read<AuthBloc>()
                              .add(const AuthModeChanged(AuthFormMode.signIn)),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: _SegmentButton(
                          label: l10n.createAccount,
                          selected: isRegister,
                          onTap: () => context.read<AuthBloc>().add(
                                const AuthModeChanged(AuthFormMode.register),
                              ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 26),
                Text(
                  isRegister ? l10n.letsStartTitle : l10n.welcomeBackTitle,
                  style: ZTypography.inter(
                    fontSize: 27,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.035 * 27,
                    color: ZColors.loginInk,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  isRegister
                      ? l10n.letsStartSubtitle
                      : l10n.welcomeBackSubtitle,
                  style: ZTypography.inter(
                    fontSize: 13.5,
                    color: ZColors.loginInk2,
                  ),
                ),
                const SizedBox(height: 22),

                if (isRegister)
                  _LightBoxField(
                    controller: _nameController,
                    icon: ZIconName.user,
                    hint: l10n.nameLabel,
                  ),
                _LightBoxField(
                  controller: _emailController,
                  icon: ZIconName.mail,
                  hint: l10n.emailLabel,
                  keyboardType: TextInputType.emailAddress,
                ),
                _LightBoxField(
                  controller: _passwordController,
                  icon: ZIconName.lock,
                  hint: l10n.passwordLabel,
                  obscureText: _obscurePassword,
                  trailing: GestureDetector(
                    onTap: () =>
                        setState(() => _obscurePassword = !_obscurePassword),
                    behavior: HitTestBehavior.opaque,
                    child: SizedBox(
                      width: 36,
                      height: 36,
                      child: Center(
                        child: ZIcon(
                          _obscurePassword ? ZIconName.eye : ZIconName.eyeOff,
                          size: 17,
                          color: ZColors.loginIcon,
                        ),
                      ),
                    ),
                  ),
                ),

                if (!isRegister)
                  Align(
                    alignment: Alignment.centerRight,
                    child: GestureDetector(
                      onTap: () {
                        final email = _emailController.text.trim().isEmpty
                            ? state.user.email
                            : _emailController.text.trim();
                        context
                            .read<AuthBloc>()
                            .add(AuthResetPasswordRequested(email));
                        ZToast.show(context, l10n.forgotPasswordSent(email));
                      },
                      behavior: HitTestBehavior.opaque,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 2,
                          vertical: 6,
                        ),
                        child: Text(
                          l10n.forgotPassword,
                          style: ZTypography.inter(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w500,
                            color: ZColors.loginInk2,
                          ),
                        ),
                      ),
                    ),
                  ),

                const SizedBox(height: 16),
                ZButton(
                  label: isRegister ? l10n.createAccount : l10n.signIn,
                  height: 58,
                  radius: ZRadius.buttonLarge,
                  onPressed: () {
                    if (isRegister) {
                      context.read<AuthBloc>().add(
                            AuthRegisterRequested(
                              name: _nameController.text,
                              email: _emailController.text,
                              password: _passwordController.text,
                            ),
                          );
                    } else {
                      context.read<AuthBloc>().add(
                            AuthSignInRequested(
                              email: _emailController.text,
                              password: _passwordController.text,
                            ),
                          );
                    }
                  },
                ),

                // Apple y Google al costado
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _OAuthButton(
                        icon: ZIconName.apple,
                        label: l10n.appleLabel,
                        onTap: () {
                          ZToast.show(
                            context,
                            l10n.signingInWith(l10n.appleLabel),
                          );
                          context
                              .read<AuthBloc>()
                              .add(AuthOAuthRequested(l10n.appleLabel));
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: _OAuthButton(
                        icon: ZIconName.google,
                        label: l10n.googleLabel,
                        onTap: () {
                          ZToast.show(
                            context,
                            l10n.signingInWith(l10n.googleLabel),
                          );
                          context
                              .read<AuthBloc>()
                              .add(AuthOAuthRequested(l10n.googleLabel));
                        },
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),
                Center(
                  child: GestureDetector(
                    onTap: () => context
                        .read<AuthBloc>()
                        .add(const AuthGuestRequested()),
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        l10n.enterAsGuest,
                        style: ZTypography.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: ZColors.loginInk2,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );

        return Scaffold(
          backgroundColor: ZColors.splashBg,
          body: Stack(
            clipBehavior: Clip.hardEdge,
            children: [
              // Fondo splash oscuro
              Positioned(
                top: -120,
                left: (MediaQuery.sizeOf(context).width - 620) / 2,
                child: Container(
                  width: 620,
                  height: 620,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        ZColors.acc.withValues(alpha: 0.42),
                        ZColors.acc.withValues(alpha: 0.08),
                        Colors.transparent,
                      ],
                      stops: const [0.0, 0.46, 0.68],
                    ),
                  ),
                ),
              ),
              Positioned(
                top: MediaQuery.paddingOf(context).top + 38,
                left: 0,
                right: 0,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 52 * 0.2),
                    child: Text(
                      l10n.splashWordmark,
                      style: ZTypography.inter(
                        fontSize: 52,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 52 * 0.2,
                        height: 1.0,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                top: MediaQuery.paddingOf(context).top + 96,
                left: 0,
                right: 0,
                child: Center(
                  child: SizedBox(
                    width: 390,
                    height: 225,
                    child: ProductShoeArt(colorway: redColorway),
                  ),
                ),
              ),

              // Hoja clara desde abajo
              Align(
                alignment: Alignment.bottomCenter,
                child: reduce
                    ? sheetWidget
                    : SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 1),
                          end: Offset.zero,
                        ).animate(
                          CurvedAnimation(
                            parent: _sheetController,
                            curve: ZCurve.sheet,
                          ),
                        ),
                        child: sheetWidget,
                      ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _SegmentButton extends StatelessWidget {
  const _SegmentButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: context.motionDuration(const Duration(milliseconds: 200)),
        height: 42,
        decoration: BoxDecoration(
          color: selected ? ZColors.acc : Colors.transparent,
          borderRadius: BorderRadius.circular(13),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: ZTypography.inter(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: selected ? Colors.white : ZColors.loginSegInactive,
          ),
        ),
      ),
    );
  }
}

class _LightBoxField extends StatefulWidget {
  const _LightBoxField({
    required this.controller,
    required this.icon,
    required this.hint,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.trailing,
  });

  final TextEditingController controller;
  final ZIconName icon;
  final String hint;
  final TextInputType keyboardType;
  final bool obscureText;
  final Widget? trailing;

  @override
  State<_LightBoxField> createState() => _LightBoxFieldState();
}

class _LightBoxFieldState extends State<_LightBoxField> {
  final FocusNode _focusNode = FocusNode();
  bool _hasFocus = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_onFocus);
  }

  void _onFocus() {
    if (mounted) setState(() => _hasFocus = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_onFocus);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: context.motionDuration(const Duration(milliseconds: 200)),
      height: 56,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.fromLTRB(16, 0, 8, 0),
      decoration: BoxDecoration(
        color: _hasFocus ? Colors.white : ZColors.loginInputBg,
        borderRadius: BorderRadius.circular(ZRadius.field),
        border: _hasFocus
            ? Border.all(color: ZColors.acc, width: 1.6)
            : Border.all(color: Colors.transparent, width: 1.6),
      ),
      child: Row(
        children: [
          ZIcon(widget.icon, size: 18, color: ZColors.loginIcon),
          const SizedBox(width: 11),
          Expanded(
            child: TextField(
              focusNode: _focusNode,
              controller: widget.controller,
              keyboardType: widget.keyboardType,
              obscureText: widget.obscureText,
              cursorColor: ZColors.acc,
              style: ZTypography.inter(
                fontSize: 14.5,
                fontWeight: FontWeight.w500,
                color: ZColors.loginInk,
              ),
              decoration: InputDecoration(
                hintText: widget.hint,
                hintStyle: ZTypography.inter(
                  fontSize: 14.5,
                  color: ZColors.loginPlaceholder,
                ),
                border: InputBorder.none,
                isDense: true,
                contentPadding: EdgeInsets.zero,
              ),
            ),
          ),
          if (widget.trailing != null) widget.trailing!,
        ],
      ),
    );
  }
}

class _OAuthButton extends StatelessWidget {
  const _OAuthButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final ZIconName icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: 52,
        decoration: BoxDecoration(
          color: ZColors.loginInputBg,
          borderRadius: BorderRadius.circular(ZRadius.field),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ZIcon(icon, size: 18, color: ZColors.loginInk),
            const SizedBox(width: 8),
            Text(
              label,
              style: ZTypography.inter(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: ZColors.loginInk,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
