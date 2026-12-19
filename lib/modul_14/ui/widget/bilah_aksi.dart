import 'package:material_ui/material_ui.dart';

class BilahAksi extends StatelessWidget {
  final bool sibuk;
  final VoidCallback onMuatUlang;
  final VoidCallback? onGanggu;
  final VoidCallback? onKedaluwarsa;
  final VoidCallback? onKeluar;

  const BilahAksi({
    super.key,
    required this.sibuk,
    required this.onMuatUlang,
    this.onGanggu,
    this.onKedaluwarsa,
    this.onKeluar,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      children: [
        TextButton(
          onPressed: sibuk ? null : onMuatUlang,
          child: const Text('Muat ulang'),
        ),
        if (onGanggu != null)
          TextButton(
            onPressed: sibuk ? null : onGanggu,
            child: const Text('Simulasikan 503'),
          ),
        if (onKedaluwarsa != null)
          TextButton(
            onPressed: sibuk ? null : onKedaluwarsa,
            child: const Text('Akhiri sesi server'),
          ),
        if (onKeluar != null)
          TextButton(
            onPressed: sibuk ? null : onKeluar,
            child: const Text('Keluar'),
          ),
      ],
    );
  }
}
