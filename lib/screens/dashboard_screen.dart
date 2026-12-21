import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:catatan_pengeluaran/providers/kategori_provider.dart';
import 'package:catatan_pengeluaran/providers/pengeluaran_provider.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final daftar = ref.watch(pengeluaranSelector);
    final total = ref.watch(totalSelector);
    final kategori = ref.watch(kategoriProvider);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Total pengeluaran: ${getNamaKategori(kategori)}'),
          Text(
            formatRupiah(total),
            style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: daftar.isEmpty
                ? const Center(child: Text('Belum ada pengeluaran.'))
                : ListView.builder(
                    itemCount: daftar.length,
                    itemBuilder: (context, index) {
                      final item = daftar[index];

                      return ListTile(
                        title: Text(item.nama),
                        subtitle: Text(
                          '${getNamaKategori(item.kategori)}'
                          ' - ${formatRupiah(item.jumlah)}',
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          tooltip: 'Hapus',
                          onPressed: () {
                            final semua = ref.read(pengeluaranProvider);

                            // Buat list baru tanpa item yang dihapus.
                            ref.read(pengeluaranProvider.notifier).state = semua
                                .where((data) => data != item)
                                .toList();
                          },
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
