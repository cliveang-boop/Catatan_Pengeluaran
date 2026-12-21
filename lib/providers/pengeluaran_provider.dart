import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import 'package:catatan_pengeluaran/providers/kategori_provider.dart';

class Pengeluaran {
  final String nama;
  final int jumlah;
  final Kategori kategori;

  Pengeluaran({
    required this.nama,
    required this.jumlah,
    required this.kategori,
  });

  // Membuat object Pengeluaran dari data JSON yang tersimpan.
  factory Pengeluaran.fromJson(Map<String, dynamic> json) {
    return Pengeluaran(
      nama: json['nama'] as String,
      jumlah: json['jumlah'] as int,
      kategori: Kategori.values.byName(json['kategori'] as String),
    );
  }

  // Mengubah object Pengeluaran menjadi data yang bisa disimpan.
  Map<String, dynamic> toJson() {
    return {'nama': nama, 'jumlah': jumlah, 'kategori': kategori.name};
  }
}

// Mengubah angka menjadi format rupiah, misalnya 15000 menjadi "Rp 15.000".
String formatRupiah(int jumlah) {
  final angka = jumlah.toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => '.',
  );
  return 'Rp $angka';
}

// Menyimpan seluruh data pengeluaran. Nilainya bisa diubah.
final pengeluaranProvider = StateProvider<List<Pengeluaran>>((_) => []);

// Menghasilkan daftar pengeluaran sesuai kategori yang dipilih.
// Dihitung ulang jika data ATAU kategori berubah.
final pengeluaranSelector = Provider<List<Pengeluaran>>((ref) {
  final daftar = ref.watch(pengeluaranProvider);
  final kategori = ref.watch(kategoriProvider);

  if (kategori == Kategori.semua) {
    return daftar;
  }
  return daftar.where((item) => item.kategori == kategori).toList();
});

// Menghitung total dari daftar yang sedang ditampilkan.
final totalSelector = Provider<int>((ref) {
  final daftar = ref.watch(pengeluaranSelector);

  int total = 0;
  for (final item in daftar) {
    total += item.jumlah;
  }
  return total;
});
