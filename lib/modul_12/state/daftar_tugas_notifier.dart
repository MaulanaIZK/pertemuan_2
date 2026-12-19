import 'package:flutter/foundation.dart';

import '../data/repositori_tugas.dart';
import '../model/rekaman_tugas.dart';
import '../model/tugas.dart';

class DaftarTugasNotifier extends ChangeNotifier {
  final RepositoriTugas _repositori;

  bool _ditutup = false;
  bool _sibuk = false;
  String? _pesan;
  List<RekamanTugas> _daftar = const [];

  DaftarTugasNotifier(this._repositori);

  List<RekamanTugas> get daftar => _daftar;
  bool get sibuk => _sibuk;
  String? get pesan => _pesan;

  Future<void> muat() => _jalankan();

  Future<void> tambah(Tugas tugas) =>
      _jalankan(() => _repositori.tambah(tugas));

  Future<void> ubah(RekamanTugas rekaman) =>
      _jalankan(() => _repositori.ubah(rekaman));

  Future<void> hapus(int id) => _jalankan(() => _repositori.hapus(id));

  Future<void> _jalankan([Future<void> Function()? aksi]) async {
    if (_sibuk || _ditutup) return;
    _sibuk = true;
    _pesan = null;
    notifyListeners();
    try {
      if (aksi != null) await aksi();
      final hasil = await _repositori.baca();

      if (!_ditutup) _daftar = hasil;
    } catch (galat) {
      if (!_ditutup) _pesan = galat.toString();
    } finally {
      if (!_ditutup) {
        _sibuk = false;
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _ditutup = true;
    super.dispose();
  }
}
