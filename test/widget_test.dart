
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:aplikasi_akademik/main.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
    databaseFactory = databaseFactoryFfi;
  });

  testWidgets('Dashboard menampilkan halaman akademik',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Beri waktu database selesai dimuat.
    await tester.runAsync(() async {
      await Future.delayed(const Duration(seconds: 2));
    });

    await tester.pump();

    expect(find.text('Aplikasi Akademik'), findsOneWidget);
    expect(find.text('Mahasiswa'), findsOneWidget);
    expect(find.text('Mata Kuliah'), findsOneWidget);
  });

  testWidgets('Tombol tambah membuka form mahasiswa',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.runAsync(() async {
      await Future.delayed(const Duration(seconds: 2));
    });

    await tester.pump();

    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    expect(find.text('Tambah Mahasiswa'), findsOneWidget);
    expect(find.text('Nama Lengkap'), findsOneWidget);
  });
}
