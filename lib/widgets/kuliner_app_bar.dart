import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// App bar hijau dengan logo + judul (dan tombol Login opsional).
class KulinerAppBar extends StatelessWidget implements PreferredSizeWidget {
  final bool showLogin;
  const KulinerAppBar({super.key, this.showLogin = false});

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: AppColors.green,
      automaticallyImplyLeading: false,
      titleSpacing: 16,
      title: Row(
        children: [
          Container(
            width: 34,
            height: 28,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(Icons.ramen_dining,
                size: 18, color: AppColors.green),
          ),
          const SizedBox(width: 10),
          const Text(
            'Kuliner Baturaden',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
      actions: [
        if (showLogin)
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: TextButton(
              style: TextButton.styleFrom(
                backgroundColor: AppColors.cream,
                foregroundColor: AppColors.green,
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 6),
                minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
              ),
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                    content: Text('Halaman Login ada di section berikutnya')));
              },
              child: const Text('Login',
                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
            ),
          ),
      ],
    );
  }
}
