import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

// 1. Pastikan import ini mengarah ke file main.dart di project kamu
// Ganti 'hello_shafwan' sesuai dengan nama project di pubspec.yaml jika berbeda
import 'package:hello_shafwan/main.dart'; 

void main() {
  testWidgets('Memastikan Form Produk muncul dan dapat diakses', (WidgetTester tester) async {
    // 2. Menjalankan aplikasi (MyApp adalah class di main.dart kamu)
    await tester.pumpWidget(const MyApp());

    // 3. Memastikan Judul AppBar "Form Produk" muncul
    expect(find.text('Form Produk'), findsOneWidget);

    // 4. Memastikan Label Input muncul di layar
    expect(find.text('Kode Produk'), findsOneWidget);
    expect(find.text('Nama Produk'), findsOneWidget);
    expect(find.text('Harga Produk'), findsOneWidget);

    // 5. Memastikan tombol Simpan ada
    expect(find.byType(ElevatedButton), findsOneWidget);
    expect(find.text('Simpan'), findsOneWidget);
  });
}