import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// Gambar makanan. Kalau asset belum ada, tampil placeholder berikon.
class FoodImage extends StatelessWidget {
  final String? asset;
  final double? width;
  final double? height;
  final double radius;
  final IconData icon;

  const FoodImage({
    super.key,
    this.asset,
    this.width,
    this.height,
    this.radius = 8,
    this.icon = Icons.ramen_dining,
  });

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      color: AppColors.placeholder,
      child: Center(
        child: Icon(icon, size: 32, color: AppColors.green),
      ),
    );
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: width,
        height: height,
        child: asset == null
            ? placeholder
            : Image.asset(
                asset!,
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => placeholder,
              ),
      ),
    );
  }
}
