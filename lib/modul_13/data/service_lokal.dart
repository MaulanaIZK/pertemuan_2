import 'package:shared_preferences/shared_preferences.dart';

abstract interface class ServiceLokal {
  Future<String?> baca(String kunci);
  Future<void> tulis(String kunci, String nilai);
  Future<void> hapus(String kunci);
}

class ServiceLokalPreferensi implements ServiceLokal {
  final SharedPreferencesAsync _preferensi;

  ServiceLokalPreferensi([SharedPreferencesAsync? preferensi])
    : _preferensi = preferensi ?? SharedPreferencesAsync();

  @override
  Future<String?> baca(String kunci) => _preferensi.getString(kunci);

  @override
  Future<void> tulis(String kunci, String nilai) =>
      _preferensi.setString(kunci, nilai);

  @override
  Future<void> hapus(String kunci) => _preferensi.remove(kunci);
}
