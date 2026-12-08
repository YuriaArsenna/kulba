import 'package:flutter/material.dart';
import '../data/kuliner_data.dart';
import '../models/kuliner.dart';
import '../theme/app_colors.dart';
import '../utils/navigation.dart';
import '../widgets/breadcrumb_row.dart';
import '../widgets/chip_row.dart';
import '../widgets/food_card.dart';
import '../widgets/info_card.dart';
import '../widgets/page_shell.dart';
import '../widgets/page_title.dart';
import '../widgets/primary_button.dart';
import '../widgets/section_title.dart';

class ListScreen extends StatefulWidget {
  final String query;
  final int kategori;
  final String area;
  final String harga;
  const ListScreen({
    super.key,
    this.query = 'kuliner lokal',
    this.kategori = 0,
    this.area = 'Semua',
    this.harga = 'Semua',
  });

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  late int _kategori = widget.kategori;

  List<Kuliner> get _hasil {
    if (_kategori == 0) return semuaKuliner;
    final label = kategoriFilter[_kategori].toUpperCase();
    return semuaKuliner.where((k) => k.kategori == label).toList();
  }

  @override
  Widget build(BuildContext context) {
    final hasil = _hasil;
    return PageShell(
      children: [
        const BreadcrumbRow(rightLabel: 'Cari Kuliner'),
        const PageTitle('Daftar Kuliner',
            subtitle: 'Hasil pencarian kuliner di sekitar Baturaden.'),
        InfoCard(
          color: AppColors.cream,
          padding: const EdgeInsets.all(10),
          child: Text(
            'Pencarian: “${widget.query}”\n'
            'Area: ${widget.area} • Harga: ${widget.harga} • ${hasil.length} hasil',
            style: const TextStyle(
                fontSize: 11, color: AppColors.text, height: 1.5),
          ),
        ),
        ChipRow(
          labels: kategoriFilter,
          selected: _kategori,
          onSelected: (i) => setState(() => _kategori = i),
        ),
        const SizedBox(height: 14),
        const SectionTitle('Pilihan kuliner'),
        if (hasil.isEmpty)
          const InfoCard(
            color: AppColors.cream,
            child: Text('Belum ada kuliner untuk kategori ini.',
                style: TextStyle(fontSize: 12, color: AppColors.text)),
          ),
        for (final k in hasil)
          FoodCard(item: k, onTap: () => goDetail(context, k)),
        const SizedBox(height: 4),
        PrimaryButton('Ubah pencarian',
            onTap: () => Navigator.of(context).pop()),
      ],
    );
  }
}
