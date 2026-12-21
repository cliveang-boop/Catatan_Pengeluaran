# Catatan Pengeluaran

Aplikasi Flutter sederhana untuk mencatat pengeluaran, dibuat dengan Riverpod.

## Fitur

- Menambah dan menghapus pengeluaran
- Memfilter pengeluaran per kategori
- Total terhitung otomatis

Data disimpan di perangkat dengan Shared Preferences, sehingga tetap ada saat aplikasi dibuka lagi.

## Cara menjalankan

Butuh Flutter dengan Dart 3.9.2 atau lebih baru.

```
flutter pub get
flutter run
```

## Membuat APK

```
flutter build apk --release
```

Hasilnya ada di `build/app/outputs/flutter-apk/app-release.apk`.
