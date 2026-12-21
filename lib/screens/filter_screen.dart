import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:catatan_pengeluaran/providers/kategori_provider.dart';

class FilterScreen extends ConsumerWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final kategori = ref.watch(kategoriProvider);

    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Tampilkan kategori:'),
          RadioGroup<Kategori>(
            groupValue: kategori,
            onChanged: (value) {
              ref.read(kategoriProvider.notifier).state = value!;
            },
            child: Column(
              children: [
                for (final item in Kategori.values)
                  ListTile(
                    title: Text(getNamaKategori(item)),
                    leading: Radio<Kategori>(value: item),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
