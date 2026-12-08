import 'package:flutter/material.dart';
import 'kuliner_app_bar.dart';

/// Kerangka halaman: app bar + isi yang bisa di-scroll.
class PageShell extends StatelessWidget {
  final bool showLogin;
  final List<Widget> children;
  const PageShell({super.key, required this.children, this.showLogin = false});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: KulinerAppBar(showLogin: showLogin),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: children,
          ),
        ),
      ),
    );
  }
}
