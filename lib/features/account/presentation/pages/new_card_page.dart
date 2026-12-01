import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/utils/validators.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/core/widgets/z_dark_field.dart';
import 'package:zapas/core/widgets/z_icons.dart';
import 'package:zapas/core/widgets/z_scaffold.dart';
import 'package:zapas/core/widgets/z_toast.dart';
import 'package:zapas/core/widgets/z_top_bar.dart';
import 'package:zapas/features/account/presentation/bloc/account_bloc.dart';

class NewCardPage extends StatefulWidget {
  const NewCardPage({super.key});

  @override
  State<NewCardPage> createState() => _NewCardPageState();
}

class _NewCardPageState extends State<NewCardPage> {
  final _numberController = TextEditingController(text: '4417 8820 1934 5006');
  final _holderController = TextEditingController(text: 'Michael Dev');
  final _expiryController = TextEditingController(text: '08/29');
  final _cvvController = TextEditingController(text: '482');

  @override
  void dispose() {
    _numberController.dispose();
    _holderController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final last4 = ZValidators.cardLast4(_numberController.text);
    final holderPreview = _holderController.text.trim().isEmpty
        ? 'MICHAEL DEV'
        : _holderController.text.trim().toUpperCase();
    final expiryPreview = _expiryController.text.trim().isEmpty
        ? '08/29'
        : _expiryController.text.trim();

    return ZScaffold(
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(bottom: 60),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ZTopBar(title: l10n.newCardTitle),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Vista previa en vivo de la tarjeta
                  ClipRRect(
                    borderRadius: BorderRadius.circular(ZRadius.largeCard),
                    child: Container(
                      width: double.infinity,
                      constraints: const BoxConstraints(minHeight: 156),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(ZRadius.largeCard),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            ZColors.cardPreviewStart,
                            ZColors.cardPreviewMid,
                            ZColors.cardPreviewEnd,
                          ],
                          stops: [0.0, 0.6, 1.0],
                        ),
                        border: ZDecorations.panelBorder,
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            right: -40,
                            top: -60,
                            child: Container(
                              width: 220,
                              height: 220,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: RadialGradient(
                                  colors: [
                                    ZColors.acc.withValues(alpha: 0.35),
                                    Colors.transparent,
                                  ],
                                  stops: const [0.0, 0.68],
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 20,
                            top: 20,
                            child: ZIcon(
                              ZIconName.card,
                              size: 22,
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(22),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const SizedBox(height: 16),
                                Text(
                                  l10n.cardPreviewMask(last4),
                                  style: ZTypography.inter(
                                    fontSize: 17,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.14 * 17,
                                  ),
                                ),
                                const SizedBox(height: 34),
                                Text(
                                  l10n.cardPreviewFooter(
                                    holderPreview,
                                    expiryPreview,
                                  ),
                                  style: ZTypography.inter(
                                    fontSize: 12,
                                    letterSpacing: 0.06 * 12,
                                    color: ZColors.ink2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  ZDarkField(
                    label: l10n.cardNumberLabel,
                    icon: ZIconName.card,
                    controller: _numberController,
                    keyboardType: TextInputType.number,
                    onChanged: (_) => setState(() {}),
                  ),
                  ZDarkField(
                    label: l10n.cardHolderLabel,
                    icon: ZIconName.user,
                    controller: _holderController,
                    onChanged: (_) => setState(() {}),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ZDarkField(
                          label: l10n.cardExpiryLabel,
                          icon: ZIconName.edit,
                          controller: _expiryController,
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: ZDarkField(
                          label: l10n.cardCvvLabel,
                          icon: ZIconName.lock,
                          controller: _cvvController,
                          obscureText: true,
                          keyboardType: TextInputType.number,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ZButton(
                    label: l10n.saveCard,
                    onPressed: () {
                      context.read<AccountBloc>().add(
                            AccountPaymentMethodAdded(
                              last4: last4,
                              expiry: expiryPreview,
                            ),
                          );
                      ZToast.show(context, l10n.cardSavedToast);
                      context.pop();
                    },
                  ),
                  const SizedBox(height: 14),
                  Text(l10n.cardPrototypeHint, style: ZTypography.label),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
