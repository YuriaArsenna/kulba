import 'package:flutter/material.dart';

class Kuliner {
  final String kategori; // MAKANAN / CAMILAN / MINUMAN
  final String nama;
  final String deskripsi;
  final int harga;
  final String? gambar; // path asset (opsional)

  const Kuliner(this.kategori, this.nama, this.deskripsi, this.harga,
      {this.gambar});

  IconData get icon {
    switch (kategori) {
      case 'CAMILAN':
        return Icons.bakery_dining;
      case 'MINUMAN':
        return Icons.local_cafe;
      default:
        return Icons.ramen_dining;
    }
  }
}
