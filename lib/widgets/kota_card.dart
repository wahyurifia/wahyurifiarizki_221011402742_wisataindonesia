import 'package:flutter/material.dart';
import 'package:wisata_indonesia/pages/wisata_list_page.dart';

class KotaCard extends StatelessWidget {
  final String kota;
  const KotaCard({required this.kota});

  static const Map<String, String> kotaEmoji = {
    'Bali': '🌴',
    'Jakarta': '🏙️',
    'Yogyakarta': '⛩️',
    'Raja Ampat': '🤿',
  };

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => WisataListPage(filterKota: kota)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primaryContainer,
          borderRadius: BorderRadius.circular(12),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        child: Row(
          children: [
            Text(kotaEmoji[kota] ?? '', style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 8),
            Text(
              kota,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14),
            ),
            const Spacer(),
            const Icon(Icons.chevron_right, size: 18),
          ],
        ),
      ),
    );
  }
}
