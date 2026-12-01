import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_tokens.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/widgets/z_icons.dart';

class ZDarkField extends StatefulWidget {
  const ZDarkField({
    super.key,
    required this.label,
    required this.icon,
    required this.controller,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.onChanged,
  });

  final String label;
  final ZIconName icon;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final bool obscureText;
  final ValueChanged<String>? onChanged;

  @override
  State<ZDarkField> createState() => _ZDarkFieldState();
}

class _ZDarkFieldState extends State<ZDarkField> {
  final FocusNode _focusNode = FocusNode();
  bool _hasFocus = false;

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(_handleFocus);
  }

  void _handleFocus() {
    if (mounted) setState(() => _hasFocus = _focusNode.hasFocus);
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocus);
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.label,
            style: ZTypography.inter(
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
              color: ZColors.ink2,
            ),
          ),
          const SizedBox(height: 7),
          AnimatedContainer(
            duration: context.motionDuration(const Duration(milliseconds: 200)),
            height: 54,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: _hasFocus ? ZColors.card2 : ZColors.soft,
              borderRadius: BorderRadius.circular(ZRadius.field),
              border: Border.all(
                color: _hasFocus ? ZColors.acc : ZColors.line,
                width: _hasFocus ? 1.6 : 1,
              ),
            ),
            child: Row(
              children: [
                ZIcon(widget.icon, size: 18, color: ZColors.ink2),
                const SizedBox(width: 11),
                Expanded(
                  child: TextField(
                    focusNode: _focusNode,
                    controller: widget.controller,
                    keyboardType: widget.keyboardType,
                    obscureText: widget.obscureText,
                    onChanged: widget.onChanged,
                    cursorColor: ZColors.acc,
                    style: ZTypography.inter(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w500,
                      color: ZColors.ink,
                    ),
                    decoration: const InputDecoration(
                      border: InputBorder.none,
                      isDense: true,
                      contentPadding: EdgeInsets.zero,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
