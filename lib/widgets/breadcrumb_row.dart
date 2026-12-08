import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Baris kecil "‹ Beranda ........ ‹ Halaman sebelumnya".
class BreadcrumbRow extends StatelessWidget {
  final String? rightLabel;
  const BreadcrumbRow({super.key, this.rightLabel});

  @override
  Widget build(BuildContext context) {
    const style = TextStyle(fontSize: 11, color: AppColors.green);
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          GestureDetector(
            onTap: () =>
                Navigator.of(context).popUntil((route) => route.isFirst),
            child: const Text('‹ Beranda', style: style),
          ),
          if (rightLabel != null)
            GestureDetector(
              onTap: () => Navigator.of(context).pop(),
              child: Text('‹ $rightLabel', style: style),
            ),
        ],
      ),
    );
  }
}
