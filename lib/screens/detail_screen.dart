import 'package:flutter/material.dart';
import '../data/kuliner_data.dart';
import '../models/kuliner.dart';
import '../theme/app_colors.dart';
import '../widgets/breadcrumb_row.dart';
import '../widgets/food_image.dart';
import '../widgets/info_card.dart';
import '../widgets/page_shell.dart';
import '../widgets/page_title.dart';
import '../widgets/section_title.dart';
import '../widgets/tab_switcher.dart';

class DetailScreen extends StatelessWidget {
  final Kuliner item;
  const DetailScreen({super.key, this.item = sotoSokaraja});

  Widget _row(String k, String v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 56,
            child: Text(k,
                style: const TextStyle(fontSize: 11, color: AppColors.text)),
          ),
          const Text(':  ', style: TextStyle(fontSize: 11)),
          Expanded(
            child: Text(v,
                style: const TextStyle(fontSize: 11, color: AppColors.text)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      children: [
        const BreadcrumbRow(rightLabel: 'Daftar Kuliner'),
        PageTitle('Detail Kuliner', subtitle: '${item.nama} di Warung Lereng.'),
        FoodImage(
          asset: item.gambar,
          width: double.infinity,
          height: 160,
          radius: 12,
          icon: item.icon,
        ),
        const SizedBox(height: 12),
        InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Warung Lereng',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.green)),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: AppColors.border),
                ),
                child: const Text('Usaha',
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600)),
              ),
              const SizedBox(height: 10),
              const Text(
                'Soto berkuah hangat dengan ketupat dan sambal kacang. '
                'Pilihan lain: Mendoan hangat dan Sate kelinci untuk teman jelajah.',
                style:
                    TextStyle(fontSize: 11, color: AppColors.text, height: 1.4),
              ),
              const SizedBox(height: 10),
              _row('Harga', 'Rp18.000 / porsi soto'),
              _row('Jam', '09.00–18.00 setiap hari'),
              _row('Ulasan', '4,3 / 5 dari 3 ulasan tampil'),
            ],
          ),
        ),
        const SizedBox(height: 6),
        const SectionTitle('Jelajahi tempat ini'),
        const TabSwitcher(selected: 0, replace: false),
        const SizedBox(height: 12),
        const InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Sekilas fasilitas',
                  style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      color: AppColors.green)),
              SizedBox(height: 8),
              Text(
                'Fasilitas: tempat duduk sederhana, area parkir, dan pilihan '
                'makan di tempat. Hubungi pemilik untuk konfirmasi sebelum berkunjung.',
                style:
                    TextStyle(fontSize: 11, color: AppColors.text, height: 1.4),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
