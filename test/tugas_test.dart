import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:pertemuan_2/modul_14/data/galat_http.dart';
import 'package:pertemuan_2/modul_14/data/repositori_api.dart';
import 'package:pertemuan_2/modul_14/data/repositori_lokal.dart';
import 'package:pertemuan_2/modul_14/data/server_latihan.dart';
import 'package:pertemuan_2/modul_14/data/service_tugas_api.dart';
import 'package:pertemuan_2/modul_14/model/rekaman_tugas.dart';
import 'package:pertemuan_2/modul_14/model/tugas.dart';
import 'package:pertemuan_2/modul_14/ui/daftar_tugas_layar.dart';
import 'package:pertemuan_2/modul_14/ui/gerbang_sesi.dart';

import 'palsu_2.dart';

void main() {
  testWidgets('Form menolak judul kosong dan menyimpan judul valid', (
    tester,
  ) async {
    final service = ServiceLokalPalsu();
    final repo = RepositoriLokal(service);
    await tester.pumpWidget(
      MaterialApp(
        home: DaftarTugasLayar(repositori: repo, sumber: 'Lokal'),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Tambah tugas'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
    expect(find.text('Judul minimal 4 karakter.'), findsOneWidget);
    await tester.enterText(find.byType(TextFormField), '  Kerjakan laporan  ');
    await tester.tap(find.text('Simpan'));
    await tester.pumpAndSettle();
    expect(find.text('Kerjakan laporan'), findsOneWidget);
    final tersimpan = await RepositoriLokal(service).baca();
    expect(tersimpan.last.tugas.judul, 'Kerjakan laporan');
  });

  test('Repositori HTTP mendukung CRUD dan pemulihan 503', () async {
    final server = ServerLatihan();
    final client = server.buatClient();
    addTearDown(client.close);
    final repo = RepositoriApi(ServiceTugasApi(client));
    await repo.tambah(const Tugas('Kerjakan laporan'));
    final baru = (await repo.baca()).last;
    await repo.ubah(RekamanTugas(baru.id, baru.tugas.ubahStatus()));
    expect((await repo.baca()).last.tugas.selesai, isTrue);
    server.gangguBerikut();
    await expectLater(
      repo.baca(),
      throwsA(isA<GalatHttp>().having((e) => e.status, 'status', 503)),
    );
    await repo.hapus(baru.id);
    final sisa = (await repo.baca()).map((item) => item.id);
    expect(sisa, isNot(contains(baru.id)));
  });

  testWidgets('401 mengembalikan pengguna ke form login', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: GerbangSesi(aman: ServiceAmanPalsu(), lokal: ServiceLokalPalsu()),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).at(0), 'mahasiswa');
    await tester.enterText(find.byType(TextField).at(1), 'latihan');
    await tester.tap(find.text('Masuk'));
    await tester.pumpAndSettle();
    expect(find.text('Sesi aktif · server latihan'), findsOneWidget);
    await tester.tap(find.text('Akhiri sesi server'));
    await tester.pumpAndSettle();
    const pesan = 'Sesi berakhir (401). Silakan masuk kembali.';
    expect(find.text(pesan), findsOneWidget);
    expect(find.text('Masuk'), findsOneWidget);
  });
}
