import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Kartu putih berbingkai tipis.
class InfoCard extends StatelessWidget {
  final Widget child;
  final Color color;
  final EdgeInsets padding;
  const InfoCard({
    super.key,
    required this.child,
    this.color = Colors.white,
    this.padding = const EdgeInsets.all(14),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: child,
    );
  }
}
