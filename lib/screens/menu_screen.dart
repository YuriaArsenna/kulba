import 'package:flutter/material.dart';
import '../data/kuliner_data.dart';
import '../widgets/breadcrumb_row.dart';
import '../widgets/food_card.dart';
import '../widgets/page_shell.dart';
import '../widgets/page_title.dart';
import '../widgets/section_title.dart';
import '../widgets/tab_switcher.dart';

class MenuScreen extends StatelessWidget {
  const MenuScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PageShell(
      children: [
        const BreadcrumbRow(rightLabel: 'Detail Kuliner'),
        const PageTitle('Menu',
            subtitle: 'Warung Lereng • daftar menu dan harga.'),
        const TabSwitcher(selected: 0),
        const SizedBox(height: 14),
        const SectionTitle('Makanan'),
        const FoodCard(item: sotoSokaraja, showPrice: true),
        const FoodCard(item: sateKelinci, showPrice: true),
        const SectionTitle('Camilan'),
        const FoodCard(item: mendoan, showPrice: true),
        const SectionTitle('Minuman'),
        const FoodCard(item: tehHangat, showPrice: true),
      ],
    );
  }
}
