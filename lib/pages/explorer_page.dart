import 'package:flutter/material.dart';
import 'package:wisata_indonesia/models/wisata_model.dart';
import 'package:wisata_indonesia/services/wisata_service.dart';
import 'package:wisata_indonesia/widgets/wisata_list_tile,.dart';

class ExplorerPage extends StatefulWidget {
  const ExplorerPage({super.key});

  @override
  State<ExplorerPage> createState() => _ExplorerPageState();
}

class _ExplorerPageState extends State<ExplorerPage> {
  String _selectedKota = 'Semua';

  List<Wisata> get filtered => _selectedKota == 'Semua'
      ? WisataService.getAll()
      : WisataService.getAll().where((w) => w.kota == _selectedKota).toList();

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Jelajahi'),
        centerTitle: false,
        backgroundColor: theme.colorScheme.surface,
      ),
      body: Column(
        children: [
          SizedBox(
            height: 50,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: WisataService.getKota().length,
              itemBuilder: (ctx, i) {
                final kota = WisataService.getKota()[i];
                final selected = kota == _selectedKota;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: FilterChip(
                    label: Text(kota),
                    selected: selected,
                    onSelected: (_) => setState(() => _selectedKota = kota),
                  ),
                );
              },
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filtered.length,
              itemBuilder: (ctx, i) => WisataListTile(wisata: filtered[i]),
            ),
          ),
        ],
      ),
    );
  }
}
