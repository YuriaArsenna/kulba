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
import 'list_screen.dart';

class SearchScreen extends StatefulWidget {
  final int initialKategori;
  const SearchScreen({super.key, this.initialKategori = 0});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController();
  late int _kategori = widget.initialKategori;
  String _area = 'Semua';
  String _harga = 'Semua';

  static const _areaList = ['Semua', 'Lereng', 'Gerbang Wisata', 'Pancuran'];
  static const _hargaList = ['Semua', '< Rp15.000', 'Rp15.000 - Rp30.000'];

  List<Kuliner> get _hasil {
    if (_kategori == 0) return semuaKuliner;
    final label = kategoriFilter[_kategori].toUpperCase();
    return semuaKuliner.where((k) => k.kategori == label).toList();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _cari() {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => ListScreen(
        query: _controller.text.trim().isEmpty
            ? 'kuliner lokal'
            : _controller.text.trim(),
        kategori: _kategori,
        area: _area,
        harga: _harga,
      ),
    ));
  }

  Widget _dropdown(String value, List<String> items, String prefix,
      ValueChanged<String> onChanged) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: AppColors.cream,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.border),
        ),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: value,
            isExpanded: true,
            icon: const Icon(Icons.keyboard_arrow_down, size: 18),
            style: const TextStyle(fontSize: 12, color: AppColors.text),
            items: [
              for (final e in items)
                DropdownMenuItem(value: e, child: Text('$prefix: $e')),
            ],
            onChanged: (v) => onChanged(v!),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final hasil = _hasil;
    return PageShell(
      children: [
        const BreadcrumbRow(),
        const PageTitle(
          'Cari Kuliner',
          subtitle:
              'Temukan cita rasa lokal untuk melengkapi jelajahmu di Baturaden.',
        ),
        // Kolom pencarian
        Container(
          padding: const EdgeInsets.fromLTRB(12, 6, 6, 6),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.border),
          ),
          child: Row(
            children: [
              const Icon(Icons.search, size: 20, color: AppColors.text),
              const SizedBox(width: 8),
              Expanded(
                child: TextField(
                  controller: _controller,
                  style: const TextStyle(fontSize: 12),
                  textInputAction: TextInputAction.search,
                  onSubmitted: (_) => _cari(),
                  decoration: const InputDecoration(
                    hintText: 'Nama kuliner atau tempat',
                    border: InputBorder.none,
                    isDense: true,
                  ),
                ),
              ),
              GestureDetector(
                onTap: _cari,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  decoration: BoxDecoration(
                    color: AppColors.sand,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text('Cari',
                      style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          color: AppColors.green)),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        ChipRow(
          labels: kategoriFilter,
          selected: _kategori,
          onSelected: (i) => setState(() => _kategori = i),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _dropdown(_area, _areaList, 'Area', (v) => setState(() => _area = v)),
            const SizedBox(width: 10),
            _dropdown(
                _harga, _hargaList, 'Harga', (v) => setState(() => _harga = v)),
          ],
        ),
        const SizedBox(height: 14),
        const Divider(color: AppColors.border, height: 1),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            const Text('Pilihan kuliner',
                style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: AppColors.green)),
            Text('${hasil.length} pilihan',
                style: const TextStyle(fontSize: 11, color: AppColors.text)),
          ],
        ),
        const SizedBox(height: 10),
        if (hasil.isEmpty)
          const InfoCard(
            color: AppColors.cream,
            child: Text('Belum ada kuliner untuk kategori ini.',
                style: TextStyle(fontSize: 12, color: AppColors.text)),
          ),
        for (final k in hasil)
          FoodCard(item: k, onTap: () => goDetail(context, k)),
      ],
    );
  }
}
