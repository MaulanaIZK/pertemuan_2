class GalatHttp implements Exception {
  final int status;

  const GalatHttp(this.status);

  @override
  String toString() => 'Permintaan gagal (HTTP $status).';
}
