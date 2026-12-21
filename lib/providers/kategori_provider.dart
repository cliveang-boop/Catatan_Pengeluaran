import 'package:flutter_riverpod/legacy.dart';

enum Kategori { semua, makanan, transportasi, belanja, lainnya }

String getNamaKategori(Kategori kategori) {
  switch (kategori) {
    case Kategori.semua:
      return 'Semua';
    case Kategori.makanan:
      return 'Makanan';
    case Kategori.transportasi:
      return 'Transportasi';
    case Kategori.belanja:
      return 'Belanja';
    case Kategori.lainnya:
      return 'Lainnya';
  }
}

// Menyimpan kategori yang sedang dipilih di halaman Filter.
final kategoriProvider = StateProvider<Kategori>((_) => Kategori.semua);
