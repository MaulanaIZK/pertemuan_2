import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';
import 'tugas_contoh.dart';

class GudangTugas {
  final _daftar = <int, Tugas>{
    for (final (i, tugas) in tugasContoh.indexed) i + 1: tugas,
  };
  int _idBerikut;

  GudangTugas({int tambahan = 0}) : _idBerikut = tugasContoh.length + 1 {
    for (var i = 1; i <= tambahan; i++) {
      _daftar[_idBerikut++] = Tugas('Tugas latihan $i');
    }
  }

  bool punya(int id) => _daftar.containsKey(id);
  void hapus(int id) => _daftar.remove(id);

  List<Map<String, dynamic>> semua() => [
    for (final e in _daftar.entries) RekamanTugas(e.key, e.value).keJson(),
  ];

  Map<String, dynamic>? halaman(int halaman, int batas) {
    if (halaman < 1 || batas < 1 || batas > 50) return null;
    final semuaItem = semua();
    return {
      'isi': semuaItem.skip((halaman - 1) * batas).take(batas).toList(),
      'halaman': halaman,
      'batas': batas,
      'total': semuaItem.length,
    };
  }

  Map<String, dynamic>? simpan(Map<String, dynamic> data, int? id) {
    final judul = data['judul'];
    final selesai = data['selesai'];
    final lampiran = data['lampiran'];
    if (judul is! String ||
        galatJudul(judul) != null ||
        selesai is! bool ||
        (lampiran != null && lampiran is! String)) {
      return null;
    }
    final nomor = id ?? _idBerikut++;
    final tugas = Tugas(
      judul.trim(),
      selesai: selesai,
      lampiran: lampiran as String?,
    );
    _daftar[nomor] = tugas;
    return RekamanTugas(nomor, tugas).keJson();
  }
}
