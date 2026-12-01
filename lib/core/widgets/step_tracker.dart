import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/widgets/z_icons.dart';

class StepTracker extends StatelessWidget {
  const StepTracker({
    super.key,
    required this.labels,
    required this.currentStepIndex,
  });

  final List<String> labels;
  final int currentStepIndex;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < labels.length; i++)
            Expanded(
              child: _StepNode(
                label: labels[i],
                isCompleted: i <= currentStepIndex,
                isFirst: i == 0,
                isLast: i == labels.length - 1,
                nextCompleted: (i + 1) <= currentStepIndex,
              ),
            ),
        ],
      ),
    );
  }
}

class _StepNode extends StatelessWidget {
  const _StepNode({
    required this.label,
    required this.isCompleted,
    required this.isFirst,
    required this.isLast,
    required this.nextCompleted,
  });

  final String label;
  final bool isCompleted;
  final bool isFirst;
  final bool isLast;
  final bool nextCompleted;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: 21,
          child: Row(
            children: [
              Expanded(
                child: isFirst
                    ? const SizedBox.shrink()
                    : Container(
                        height: 2,
                        color: isCompleted ? ZColors.acc : ZColors.line,
                      ),
              ),
              Container(
                width: 21,
                height: 21,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isCompleted ? ZColors.acc : ZColors.bg,
                  border: isCompleted
                      ? null
                      : Border.all(color: ZColors.line, width: 2),
                ),
                alignment: Alignment.center,
                child: isCompleted
                    ? const ZIcon(
                        ZIconName.check,
                        size: 11,
                        color: Colors.white,
                        strokeWidth: 3.4,
                      )
                    : null,
              ),
              Expanded(
                child: isLast
                    ? const SizedBox.shrink()
                    : Container(
                        height: 2,
                        color: nextCompleted ? ZColors.acc : ZColors.line,
                      ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 7),
        Text(
          label,
          textAlign: TextAlign.center,
          style: ZTypography.inter(
            fontSize: 10.5,
            fontWeight: isCompleted ? FontWeight.w600 : FontWeight.w400,
            color: isCompleted ? ZColors.ink : ZColors.ink2,
          ),
        ),
      ],
    );
  }
}
