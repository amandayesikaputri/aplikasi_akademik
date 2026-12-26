
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:aplikasi_akademik/main.dart';

void main() {
  testWidgets('Dashboard menampilkan daftar mahasiswa',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Data Mahasiswa'), findsOneWidget);
    expect(find.text('Amanda Yesika Putri'), findsOneWidget);
    expect(find.text('Budi Santoso'), findsOneWidget);
  });

  testWidgets('Tombol tambah membuka form mahasiswa',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    expect(find.text('Tambah Mahasiswa'), findsOneWidget);
    expect(find.text('Nama Lengkap'), findsOneWidget);
  });
}
