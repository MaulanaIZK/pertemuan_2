class Halaman<T> {
  final List<T> isi;
  final bool adaLagi;
  final DateTime? dariCache;

  const Halaman(this.isi, {required this.adaLagi, this.dariCache});
}
