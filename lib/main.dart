import "package:flutter/material.dart";

import "modul_3/modul_03_app.dart";
import "modul_2/modul_02_app.dart";
import "modul_5/modul_05_app.dart";
import "modul_1/profile_screen.dart";
import "modul_7/modul_07_app.dart";
import "modul_6/model/tugas.dart";
import 'modul_6/data/perangkat_nyata.dart';
import 'modul_6/ui/daftar_tugas_layar.dart';
import 'modul_9/data/perangkat_nyata.dart';
import 'modul_9/ui/daftar_tugas_layar.dart';
import 'modul_10/data/simulasi_tugas.dart';
import 'modul_10/data/perangkat_nyata.dart';
import 'modul_10/ui/daftar_tugas_layar.dart';
import 'modul_11/data/repositori_memori.dart';
import 'modul_11/data/repositori_tugas.dart';
import 'modul_11/data/service_tugas.dart';
import 'modul_11/data/perangkat_nyata.dart';
import 'modul_11/ui/daftar_tugas_layar.dart';
import 'modul_12/data/perangkat_nyata.dart';
import 'modul_12/data/repositori_lokal.dart';
import 'modul_12/data/service_lokal.dart';
import 'modul_12/data/sinkron_simulasi.dart';
import 'modul_12/ui/daftar_tugas_layar.dart';
import 'modul_13/data/perangkat_nyata.dart';
import 'modul_13/data/repositori_api.dart';
import 'modul_13/data/repositori_cache.dart';
import 'modul_13/data/server_latihan.dart';
import 'modul_13/data/service_lokal.dart';
import 'modul_13/data/service_tugas_api.dart';
import 'modul_13/data/sinkron_simulasi.dart';
import 'modul_13/ui/daftar_tugas_layar.dart';
import 'modul_14/ui/gerbang_sesi.dart';

void main() {
  final hasil = <String>[];
  for (final input in ['', ' abc ', ' abcd ', 'Baca materi Dart']) {
    final galat = galatJudul(input);
    if (galat != null) {
      hasil.add('Ditolak [$input]: $galat');
    } else {
      final tugas = Tugas(input.trim());
      hasil.add('Diterima [${tugas.judul}]: selesai=${tugas.selesai}');
    }
  }

  // const pakaiFixture = bool.fromEnvironment('FIXTURE');
  // final ServiceTugas service = pakaiFixture
  //     ? const ServiceFixture()
  //     : const ServiceSimulasi();
  // final RepositoriTugas repositori = RepositoriMemori(service);

  // Modul 13
  // final server = ServerLatihan(tugasTambahan: 10);
  // const gunakanCache = bool.fromEnvironment('LATIHAN_CACHE');
  // final api = RepositoriApi(ServiceTugasApi(server.buatClient()));
  // final repositori = gunakanCache
  //     ? RepositoriCache(api, ServiceLokalPreferensi())
  //     : api;

  runApp(const Modul05App());

  // runApp(
  //   MaterialApp(
  //     home: DaftarTugasLayar(
  //       ambil: repositori.ambil,
  //       perangkat: const PerangkatNyata(),
  //     ),
  //   ),
  // );

  // Modul 11
  // runApp(
  //   MaterialApp(
  //     home: DaftarTugasLayar(
  //       repositori: RepositoriLokal(ServiceLokalPreferensi()),
  //       sumber: 'Sumber: penyimpanan lokal',
  //       perangkat: const PerangkatNyata(),
  //       sinkron: sinkronSimulasi,
  //     ),
  //   ),
  // );

  // Modul 13
  // runApp(
  //   MaterialApp(
  //     home: DaftarTugasLayar(
  //       repositori: repositori,
  //       sumber: 'Sumber: server HTTP tiruan',
  //       ganggu: server.gangguBerikut,
  //       perangkat: const PerangkatNyata(),
  //       sinkron: sinkronSimulasi,
  //     ),
  //   ),
  // );

  // Modul 14
  // runApp(const MaterialApp(home: GerbangSesi()));
}

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: HomeScreen());
//   }
// }

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Kelas TRPL 2B Gila')),

//       body: Column(
//         crossAxisAlignment: CrossAxisAlignment.center,
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Text('Selamat Sore'),
//           Text('Lagi ngantuk'),
//           Text('Pulang yuk!'),
//         ],
//       ),
//     );
//   }
// }

class HasilLatihanDart extends StatelessWidget {
  final List<String> baris;

  const HasilLatihanDart({super.key, required this.baris});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Validasi data tugas')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [for (final teks in baris) Text(teks)],
      ),
    );
  }
}
