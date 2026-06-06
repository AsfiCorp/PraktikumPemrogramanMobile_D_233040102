import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pertemuan_4/main.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const MethodChannel channel = MethodChannel('plugins.flutter.io/sqflite');

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (MethodCall methodCall) async {
      if (methodCall.method == 'getDatabasesPath') {
        return 'mock_db_path';
      }
      if (methodCall.method == 'openDatabase') {
        return 1;
      }
      if (methodCall.method == 'query') {
        return <Map<String, dynamic>>[];
      }
      return null;
    });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  testWidgets('Menampilkan pesan error saat submit form kosong', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    // Verifikasi berada di HomePage dengan judul 'Catatan Mahasiswa'
    expect(find.text('Catatan Mahasiswa'), findsOneWidget);

    // Cari dan tap tombol Tambah (FloatingActionButton)
    final tambahBtn = find.text('Tambah');
    expect(tambahBtn, findsOneWidget);
    await tester.tap(tambahBtn);
    await tester.pumpAndSettle();

    // Verifikasi berada di halaman Tambah Catatan
    expect(find.text('Tambah Catatan'), findsOneWidget);

    // Tap tombol Simpan tanpa mengisi form
    final simpanBtn = find.text('Simpan');
    expect(simpanBtn, findsOneWidget);
    await tester.tap(simpanBtn);
    await tester.pumpAndSettle();

    // Verifikasi muncul pesan error 'Wajib diisi' di text fields
    expect(find.text('Wajib diisi'), findsNWidgets(2));

    // Verifikasi muncul pesan error SnackBar 'Judul dan isi tidak boleh kosong!'
    expect(find.text('Judul dan isi tidak boleh kosong!'), findsOneWidget);
  });
}
