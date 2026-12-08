import 'package:flutter/material.dart';
import '../data/kuliner_data.dart';
import '../theme/app_colors.dart';
import '../utils/navigation.dart';
import '../widgets/chip_row.dart';
import '../widgets/food_card.dart';
import '../widgets/food_image.dart';
import '../widgets/page_shell.dart';
import '../widgets/secondary_button.dart';
import '../widgets/section_title.dart';
import 'search_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  void _toSearch(BuildContext context, {int kategori = 0}) {
    Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => SearchScreen(initialKategori: kategori)));
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      showLogin: true,
      children: [
        const FoodImage(
          asset: 'assets/images/banner.jpg',
          height: 110,
          width: double.infinity,
          radius: 12,
          icon: Icons.landscape,
        ),
        const SizedBox(height: 6),
        const Text('Panduan kuliner lokal',
            style: TextStyle(fontSize: 10, color: AppColors.text)),
        const SizedBox(height: 10),
        const Text('Selamat datang!',
            style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: AppColors.green)),
        const SizedBox(height: 8),
        const Text(
          'Temukan cita rasa lokal untuk melengkapi jelajahmu di Baturaden.',
          style: TextStyle(fontSize: 12, color: AppColors.text, height: 1.4),
        ),
        const SizedBox(height: 8),
        const Text(
          'Jelajahi makanan, camilan, dan minuman di sekitar kawasan wisata. '
          'Mulai dari kuliner yang ingin kamu coba.',
          style: TextStyle(fontSize: 12, color: AppColors.text, height: 1.4),
        ),
        const SizedBox(height: 14),
        SecondaryButton('Cari Kuliner', onTap: () => _toSearch(context)),
        const SizedBox(height: 18),
        const SectionTitle('Jelajahi kategori'),
        // Makanan tampil aktif sesuai desain
        ChipRow(
          labels: const ['Makanan', 'Camilan', 'Minuman'],
          selected: 0,
          onSelected: (i) => _toSearch(context, kategori: i + 1),
        ),
        const SizedBox(height: 18),
        const SectionTitle('Inspirasi Kuliner'),
        FoodCard(
            item: sotoSokaraja, onTap: () => goDetail(context, sotoSokaraja)),
        FoodCard(item: mendoan, onTap: () => goDetail(context, mendoan)),
      ],
    );
  }
}
