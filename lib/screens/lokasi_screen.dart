import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/breadcrumb_row.dart';
import '../widgets/info_card.dart';
import '../widgets/page_shell.dart';
import '../widgets/page_title.dart';
import '../widgets/primary_button.dart';
import '../widgets/tab_switcher.dart';

class LokasiScreen extends StatelessWidget {
  const LokasiScreen({super.key});

  Widget _row(String k, String v) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 70,
            child: Text(k,
                style: const TextStyle(fontSize: 11, color: AppColors.text)),
          ),
          Expanded(
            child: Text(v,
                style: const TextStyle(fontSize: 11, color: AppColors.green)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return PageShell(
      children: [
        const BreadcrumbRow(rightLabel: 'Detail Kuliner'),
        const PageTitle('Lokasi', subtitle: 'Warung Lereng.'),
        const TabSwitcher(selected: 2),
        const SizedBox(height: 12),
        InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Alamat',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.green)),
              const SizedBox(height: 8),
              const Text(
                'Jl. Wisata No. 12, kawasan Baturaden, Banyumas, Jawa Tengah — alamat fiktif.',
                style:
                    TextStyle(fontSize: 11, color: AppColors.green, height: 1.4),
              ),
              const SizedBox(height: 10),
              _row('Patokan',
                  'Setelah gerbang wisata, belok ke jalan kecil di sisi area parkir.'),
              _row('Akses', 'Mobil, motor, atau berjalan kaki'),
              _row('Kontak', '08xx-xxxx-0012'),
            ],
          ),
        ),
        InfoCard(
          child: Column(
            children: [
              _row('Mulai', 'Gerbang wisata'),
              _row('Tujuan', 'Warung Lereng • Jl. Wisata No. 12'),
            ],
          ),
        ),
        InfoCard(
          color: AppColors.cream,
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Petunjuk',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.green)),
              SizedBox(height: 8),
              Text('1. Mulai dari gerbang wisata.',
                  style: TextStyle(fontSize: 11, color: AppColors.text)),
              SizedBox(height: 6),
              Text('2. Ikuti Jl. Wisata menuju area parkir.',
                  style: TextStyle(fontSize: 11, color: AppColors.text)),
              SizedBox(height: 6),
              Text('3. Belok ke jalan kecil. Warung Lereng menjadi titik akhir.',
                  style: TextStyle(fontSize: 11, color: AppColors.text)),
            ],
          ),
        ),
        const SizedBox(height: 4),
        PrimaryButton('Kembali ke Detail Kuliner',
            onTap: () => Navigator.of(context).pop()),
      ],
    );
  }
}
