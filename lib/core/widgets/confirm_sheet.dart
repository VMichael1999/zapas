import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/l10n_ext.dart';
import 'package:zapas/core/widgets/z_button.dart';
import 'package:zapas/core/widgets/z_sheet.dart';

Future<bool?> showConfirmSheet({
  required BuildContext context,
  required String title,
  required String message,
  required String confirmLabel,
  VoidCallback? onConfirm,
}) {
  return showZSheet<bool>(
    context: context,
    builder: (ctx) => ConfirmSheet(
      title: title,
      message: message,
      confirmLabel: confirmLabel,
      onConfirm: () {
        Navigator.of(ctx).pop(true);
        onConfirm?.call();
      },
      onCancel: () => Navigator.of(ctx).pop(false),
    ),
  );
}

class ConfirmSheet extends StatelessWidget {
  const ConfirmSheet({
    super.key,
    required this.title,
    required this.message,
    required this.confirmLabel,
    required this.onConfirm,
    required this.onCancel,
  });

  final String title;
  final String message;
  final String confirmLabel;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;

  @override
  Widget build(BuildContext context) {
    return ZSheet(
      title: title,
      showClose: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(message, style: ZTypography.body),
          const SizedBox(height: 20),
          ZButton(
            label: confirmLabel,
            variant: ZButtonVariant.primary,
            onPressed: onConfirm,
          ),
          const SizedBox(height: 10),
          ZButton(
            label: context.l10n.cancel,
            variant: ZButtonVariant.soft,
            onPressed: onCancel,
          ),
        ],
      ),
    );
  }
}
