import 'package:flutter/material.dart';
import '../models/kuliner.dart';
import '../theme/app_colors.dart';
import '../utils/format.dart';
import 'food_image.dart';

/// Kartu kuliner: gambar kiri, teks kanan.
class FoodCard extends StatelessWidget {
  final Kuliner item;
  final bool showPrice; // true di halaman Menu
  final VoidCallback? onTap;
  const FoodCard({
    super.key,
    required this.item,
    this.showPrice = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FoodImage(
              asset: item.gambar,
              width: 80,
              height: 90,
              icon: item.icon,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(item.kategori,
                      style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: AppColors.text)),
                  const SizedBox(height: 2),
                  Text(item.nama,
                      style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          color: AppColors.green)),
                  const SizedBox(height: 2),
                  Text(item.deskripsi,
                      style: const TextStyle(
                          fontSize: 11, color: AppColors.text, height: 1.3)),
                  const SizedBox(height: 4),
                  if (showPrice)
                    Text(rp(item.harga),
                        style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: AppColors.brown))
                  else
                    const Text('Lihat detail',
                        style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                            color: AppColors.brown)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
