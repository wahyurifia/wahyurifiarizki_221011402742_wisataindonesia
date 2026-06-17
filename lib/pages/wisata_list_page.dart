import 'package:flutter/material.dart';
import 'package:wisata_indonesia/services/wisata_service.dart';
import 'package:wisata_indonesia/widgets/wisata_list_tile,.dart';

class WisataListPage extends StatelessWidget {
  final String filterKota;
  const WisataListPage({super.key, required this.filterKota});

  @override
  Widget build(BuildContext context) {
    final list = WisataService.getAll()
        .where((w) => w.kota == filterKota)
        .toList();
    return Scaffold(
      appBar: AppBar(title: Text('Wisata di $filterKota')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: list.length,
        itemBuilder: (ctx, i) => WisataListTile(wisata: list[i]),
      ),
    );
  }
}
