import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:catatan_pengeluaran/providers/pengeluaran_provider.dart';

class StorageService {
  // Mengubah daftar menjadi teks JSON, lalu menyimpannya ke perangkat.
  Future<void> simpan(List<Pengeluaran> daftar) async {
    final prefs = await SharedPreferences.getInstance();
    final data = daftar.map((item) => item.toJson()).toList();
    await prefs.setString('pengeluaran', jsonEncode(data));
  }

  // Mengambil teks JSON dari perangkat, lalu mengubahnya kembali jadi daftar.
  Future<List<Pengeluaran>> muat() async {
    final prefs = await SharedPreferences.getInstance();
    final teks = prefs.getString('pengeluaran');

    if (teks == null) {
      return [];
    }
    final data = jsonDecode(teks) as List<dynamic>;
    return data
        .map((item) => Pengeluaran.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
