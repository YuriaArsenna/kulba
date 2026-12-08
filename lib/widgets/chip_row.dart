import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Deretan chip pilihan (Semua/Makanan/Camilan/Minuman atau Menu/Ulasan/Lokasi).
class ChipRow extends StatelessWidget {
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onSelected;
  const ChipRow({
    super.key,
    required this.labels,
    required this.selected,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < labels.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: GestureDetector(
              onTap: () => onSelected(i),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 9),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: i == selected ? AppColors.green : AppColors.sand,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: i == selected ? AppColors.green : AppColors.brown,
                    width: 0.8,
                  ),
                ),
                child: Text(
                  labels[i],
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: i == selected ? Colors.white : AppColors.green,
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
