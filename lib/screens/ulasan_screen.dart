import 'package:flutter/material.dart';
import '../theme/app_colors.dart';
import '../widgets/breadcrumb_row.dart';
import '../widgets/info_card.dart';
import '../widgets/page_shell.dart';
import '../widgets/page_title.dart';
import '../widgets/primary_button.dart';
import '../widgets/tab_switcher.dart';

class UlasanScreen extends StatefulWidget {
  const UlasanScreen({super.key});

  @override
  State<UlasanScreen> createState() => _UlasanScreenState();
}

class _UlasanScreenState extends State<UlasanScreen> {
  final _nama = TextEditingController();
  final _pengalaman = TextEditingController();
  int _bintang = 4;

  static const _ulasan = [
    ('Ayu', '03 Okt 2026', 5,
        'Sotonya hangat, sambal kacangnya cocok. Mendoan enak dinikmati bersama.'),
    ('Bima', '02 Okt 2026', 4,
        'Tempat sederhana untuk singgah. Sate kelincinya berbumbu kuat.'),
    ('Dina', '01 Okt 2026', 4,
        'Porsi soto pas untuk makan siang. Pelayanan cukup ramah.'),
  ];

  @override
  void dispose() {
    _nama.dispose();
    _pengalaman.dispose();
    super.dispose();
  }

  Widget _field(String label, TextEditingController c, String hint,
      {int lines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w700,
                color: AppColors.green)),
        const SizedBox(height: 6),
        TextField(
          controller: c,
          minLines: lines,
          maxLines: lines,
          style: const TextStyle(fontSize: 12),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(fontSize: 12),
            isDense: true,
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.border),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: const BorderSide(color: AppColors.green),
            ),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final rata = _ulasan.fold<int>(0, (s, e) => s + e.$3) / _ulasan.length;
    final rataText = rata.toStringAsFixed(1).replaceAll('.', ',');

    return PageShell(
      children: [
        const BreadcrumbRow(rightLabel: 'Detail Kuliner'),
        PageTitle('Ulasan',
            subtitle: 'Warung Lereng • ${_ulasan.length} ulasan tampil.'),
        const TabSwitcher(selected: 1),
        const SizedBox(height: 12),
        InfoCard(
          color: AppColors.cream,
          padding: const EdgeInsets.all(10),
          child: Text('★ $rataText / 5 • ringkasan dari ${_ulasan.length} ulasan',
              style: const TextStyle(fontSize: 11, color: AppColors.text)),
        ),
        for (final u in _ulasan)
          InfoCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('${u.$1} • ${u.$2}',
                        style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: AppColors.green)),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFFD8E8D2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text('${u.$3} / 5',
                          style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                              color: AppColors.green)),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(u.$4,
                    style: const TextStyle(
                        fontSize: 11, color: AppColors.text, height: 1.4)),
              ],
            ),
          ),
        // Form tulis ulasan
        InfoCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Tulis ulasan',
                  style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                      color: AppColors.green)),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Text('Penilaian :  ',
                      style: TextStyle(fontSize: 11, color: AppColors.text)),
                  for (var i = 1; i <= 5; i++)
                    GestureDetector(
                      onTap: () => setState(() => _bintang = i),
                      child: Icon(
                        i <= _bintang ? Icons.star : Icons.star_border,
                        size: 20,
                        color: AppColors.green,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 12),
              _field('Nama', _nama, 'Nama pengunjung'),
              _field('Pengalamanmu', _pengalaman,
                  'Ceritakan menu dan pengalaman berkunjung...',
                  lines: 4),
              PrimaryButton('Kirim ulasan', onTap: () {
                // Sesuai alur desain: Kirim ulasan = kembali ke Detail Kuliner
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Terima kasih atas ulasanmu!')),
                );
                Navigator.of(context).pop();
              }),
            ],
          ),
        ),
      ],
    );
  }
}
