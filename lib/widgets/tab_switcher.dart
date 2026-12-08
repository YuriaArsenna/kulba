import 'package:flutter/material.dart';
import '../screens/lokasi_screen.dart';
import '../screens/menu_screen.dart';
import '../screens/ulasan_screen.dart';
import '../theme/app_colors.dart';

/// Tab Menu | Ulasan | Lokasi pada halaman detail.
class TabSwitcher extends StatelessWidget {
  final int selected;
  final bool replace; // true: ganti halaman (di dalam tab), false: push dari detail
  const TabSwitcher({super.key, required this.selected, this.replace = true});

  static const labels = ['Menu', 'Ulasan', 'Lokasi'];

  Widget _page(int i) {
    switch (i) {
      case 1:
        return const UlasanScreen();
      case 2:
        return const LokasiScreen();
      default:
        return const MenuScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < labels.length; i++) ...[
          if (i > 0) const SizedBox(width: 8),
          Expanded(
            child: GestureDetector(
              onTap: () {
                if (replace && i == selected) return;
                final route = MaterialPageRoute(builder: (_) => _page(i));
                if (replace) {
                  Navigator.of(context).pushReplacement(route);
                } else {
                  Navigator.of(context).push(route);
                }
              },
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 9),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: i == selected ? AppColors.green : AppColors.cream,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: AppColors.border),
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
