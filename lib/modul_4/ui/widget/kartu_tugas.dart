import 'package:material_ui/material_ui.dart';

import '../../model/tugas.dart';

class KartuTugas extends StatelessWidget {
  final Tugas tugas;
  final VoidCallback onUbah;

  const KartuTugas({super.key, required this.tugas, required this.onUbah});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            Expanded(child: Text(tugas.judul)),
            Checkbox(
              value: tugas.selesai,
              onChanged: (_) => onUbah(),
              semanticLabel: 'Status ${tugas.judul}',
            ),
          ],
        ),
      ),
    );
  }
}
