import '../model/halaman.dart';
import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';

abstract interface class RepositoriTugas {
  Future<List<RekamanTugas>> baca();

  /// Halaman bernomor mulai 1 dengan [batas] item per halaman.
  Future<Halaman<RekamanTugas>> bacaHalaman(int halaman, int batas);

  Future<void> tambah(Tugas tugas);
  Future<void> ubah(RekamanTugas rekaman);
  Future<void> hapus(int id);
}

Halaman<T> potongHalaman<T>(List<T> semua, int halaman, int batas) {
  final awal = (halaman - 1) * batas;
  final isi = semua.skip(awal).take(batas).toList();
  return Halaman(isi, adaLagi: awal + isi.length < semua.length);
}
