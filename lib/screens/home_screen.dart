import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:catatan_pengeluaran/providers/pengeluaran_provider.dart';
import 'package:catatan_pengeluaran/screens/dashboard_screen.dart';
import 'package:catatan_pengeluaran/screens/filter_screen.dart';
import 'package:catatan_pengeluaran/screens/tambah_screen.dart';
import 'package:catatan_pengeluaran/services/storage_service.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _storageService = StorageService();
  int _selectedTabIndex = 0;

  @override
  void initState() {
    super.initState();
    _muatData();
  }

  // Mengisi provider dengan data yang tersimpan saat app dibuka.
  Future<void> _muatData() async {
    final tersimpan = await _storageService.muat();
    if (!mounted) return;

    final sekarang = ref.read(pengeluaranProvider);
    ref.read(pengeluaranProvider.notifier).state = [...tersimpan, ...sekarang];
  }

  @override
  Widget build(BuildContext context) {
    // Setiap kali data berubah, simpan ke perangkat.
    ref.listen(pengeluaranProvider, (sebelum, sesudah) {
      _storageService.simpan(sesudah);
    });

    // Jumlah catatan di judul ikut berubah saat data ditambah atau dihapus.
    final jumlahCatatan = ref.watch(pengeluaranProvider).length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Catatan Pengeluaran ($jumlahCatatan)'),
      ),
      body: IndexedStack(
        index: _selectedTabIndex,
        children: const [DashboardScreen(), TambahScreen(), FilterScreen()],
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.dashboard),
            label: 'Dashboard',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle),
            label: 'Tambah',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.filter_list),
            label: 'Filter',
          ),
        ],
        currentIndex: _selectedTabIndex,
        elevation: 5,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
        onTap: (index) {
          setState(() {
            _selectedTabIndex = index;
          });
        },
      ),
    );
  }
}
