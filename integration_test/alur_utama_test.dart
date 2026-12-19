import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pertemuan_2/modul_14/data/server_latihan.dart';
import 'package:pertemuan_2/modul_14/ui/gerbang_sesi.dart';

import '../test/palsu_2.dart';

// Satu alur utama pada aplikasi utuh: masuk, tambah tugas, centang, keluar.
// Penyimpanan diganti fake agar tidak memerlukan plugin platform; server
// sudah berupa MockClient dalam proses. integration_test tidak dapat
// mengendalikan dialog izin native, sehingga fitur perangkat tidak diuji.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('masuk, tambah tugas, centang, lalu keluar', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: GerbangSesi(
          aman: ServiceAmanPalsu(),
          lokal: ServiceLokalPalsu(),
          // Tanpa tugas tambahan, tugas baru tampil di halaman pertama.
          server: ServerLatihan(wajibSesi: true),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField).at(0), 'mahasiswa');
    await tester.enterText(find.byType(TextField).at(1), 'latihan');
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    expect(find.text('Sesi aktif · server latihan'), findsOneWidget);

    await tester.tap(find.byTooltip('Tambah tugas'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextFormField), 'Kerjakan laporan');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
    expect(find.text('Kerjakan laporan'), findsOneWidget);

    await tester.tap(find.byType(Checkbox).first);
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(find.byType(Checkbox).first).value, isTrue);

    await tester.tap(find.text('Keluar'));
    await tester.pumpAndSettle();
    expect(find.text('Anda sudah keluar.'), findsOneWidget);
  });
}
