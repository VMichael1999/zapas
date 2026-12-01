import 'package:flutter/material.dart';
import 'package:zapas/core/theme/z_colors.dart';
import 'package:zapas/core/theme/z_typography.dart';
import 'package:zapas/core/utils/motion_ext.dart';
import 'package:zapas/core/widgets/brand_mark.dart';
import 'package:zapas/features/catalog/domain/entities/brand.dart';

class BrandRow extends StatelessWidget {
  const BrandRow({
    super.key,
    required this.brands,
    required this.selectedBrandId,
    required this.onBrandSelected,
  });

  final List<Brand> brands;
  final String selectedBrandId;
  final ValueChanged<String> onBrandSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 98,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 4),
        itemCount: brands.length,
        separatorBuilder: (_, _) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final brand = brands[index];
          final isSelected = brand.id == selectedBrandId;
          return Semantics(
            button: true,
            selected: isSelected,
            label: brand.name,
            child: GestureDetector(
              onTap: () => onBrandSelected(brand.id),
              behavior: HitTestBehavior.opaque,
              child: SizedBox(
                width: 66,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    AnimatedScale(
                      scale: isSelected ? 1.04 : 1.0,
                      duration: context.motionDuration(
                        const Duration(milliseconds: 200),
                      ),
                      child: AnimatedContainer(
                        duration: context.motionDuration(
                          const Duration(milliseconds: 200),
                        ),
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: isSelected ? ZColors.acc : ZColors.card,
                          border: isSelected
                              ? null
                              : Border.all(
                                  color: Colors.white.withValues(alpha: 0.07),
                                  width: 1,
                                ),
                          boxShadow: isSelected
                              ? [
                                  BoxShadow(
                                    color: ZColors.acc.withValues(alpha: 0.9),
                                    blurRadius: 22,
                                    spreadRadius: -10,
                                    offset: const Offset(0, 10),
                                  ),
                                ]
                              : null,
                        ),
                        alignment: Alignment.center,
                        child: BrandMark(
                          brand: brand,
                          color: isSelected ? Colors.white : ZColors.ink2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      brand.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: ZTypography.inter(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: isSelected ? ZColors.ink : ZColors.ink3,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
