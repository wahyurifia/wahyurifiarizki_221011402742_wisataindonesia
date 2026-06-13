import 'package:flutter/material.dart';

void main() {
  runApp(const WisataApp());
}

class WisataApp extends StatelessWidget {
  const WisataApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wisata Indonesia',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1B6CA8),
          brightness: Brightness.light,
        ),
        useMaterial3: true,
        fontFamily: 'sans-serif',
      ),
      home: const MainScreen(),
    );
  }
}

class Wisata {
  final String nama;
  final String lokasi;
  final String kota;
  final String emoji;
  final String deskripsi;
  final Color warna;

  const Wisata({
    required this.nama,
    required this.lokasi,
    required this.kota,
    required this.emoji,
    required this.deskripsi,
    required this.warna,
  });
}

const List<Wisata> semuaWisata = [
  Wisata(
    nama: 'Pantai Kuta',
    lokasi: 'Kuta, Bali',
    kota: 'Bali',
    emoji: '🏖️',
    deskripsi: 'Pantai ikonik dengan ombak indah dan sunset memukau.',
    warna: Color(0xFF0077B6),
  ),
  Wisata(
    nama: 'Ubud Rice Terrace',
    lokasi: 'Tegalalang, Bali',
    kota: 'Bali',
    emoji: '🌾',
    deskripsi: 'Sawah bertingkat yang memesona di jantung Bali.',
    warna: Color(0xFF2D6A4F),
  ),
  Wisata(
    nama: 'Tanah Lot',
    lokasi: 'Tabanan, Bali',
    kota: 'Bali',
    emoji: '🛕',
    deskripsi: 'Pura di atas batu karang di tepi laut.',
    warna: Color(0xFF6D4C41),
  ),
  Wisata(
    nama: 'Monas',
    lokasi: 'Jakarta Pusat',
    kota: 'Jakarta',
    emoji: '🗼',
    deskripsi: 'Monumen Nasional, simbol kemerdekaan Indonesia.',
    warna: Color(0xFFF4A261),
  ),
  Wisata(
    nama: 'Kota Tua',
    lokasi: 'Jakarta Barat',
    kota: 'Jakarta',
    emoji: '🏛️',
    deskripsi: 'Kawasan bersejarah peninggalan era kolonial Belanda.',
    warna: Color(0xFF8D5524),
  ),
  Wisata(
    nama: 'Kepulauan Seribu',
    lokasi: 'Teluk Jakarta',
    kota: 'Jakarta',
    emoji: '🏝️',
    deskripsi: 'Gugusan pulau dengan snorkeling dan pantai biru.',
    warna: Color(0xFF48CAE4),
  ),
  Wisata(
    nama: 'Borobudur',
    lokasi: 'Magelang',
    kota: 'Yogyakarta',
    emoji: '⛩️',
    deskripsi: 'Candi Buddha terbesar di dunia, warisan UNESCO.',
    warna: Color(0xFF6B4226),
  ),
  Wisata(
    nama: 'Prambanan',
    lokasi: 'Sleman',
    kota: 'Yogyakarta',
    emoji: '🏯',
    deskripsi: 'Kompleks candi Hindu megah peninggalan Kerajaan Mataram.',
    warna: Color(0xFF9C6644),
  ),
  Wisata(
    nama: 'Malioboro',
    lokasi: 'Kota Yogyakarta',
    kota: 'Yogyakarta',
    emoji: '🛍️',
    deskripsi: 'Jalan belanja legendaris penuh budaya dan kuliner.',
    warna: Color(0xFFE76F51),
  ),
  Wisata(
    nama: 'Raja Ampat',
    lokasi: 'Papua Barat',
    kota: 'Raja Ampat',
    emoji: '🤿',
    deskripsi: 'Surga bawah laut dengan keanekaragaman hayati terkaya.',
    warna: Color(0xFF023E8A),
  ),
  Wisata(
    nama: 'Wayag Island',
    lokasi: 'Raja Ampat',
    kota: 'Raja Ampat',
    emoji: '⛰️',
    deskripsi: 'Karst island ikonik dengan pemandangan dari puncak bukit.',
    warna: Color(0xFF0096C7),
  ),
  Wisata(
    nama: 'Pianemo',
    lokasi: 'Raja Ampat',
    kota: 'Raja Ampat',
    emoji: '🌊',
    deskripsi: 'Spot foto terbaik Raja Ampat dengan laguna biru.',
    warna: Color(0xFF00B4D8),
  ),
];

const List<String> kotaList = [
  'Semua',
  'Bali',
  'Jakarta',
  'Yogyakarta',
  'Raja Ampat',
];

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    DashboardPage(),
    ExplorerPage(),
    FavoritePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (i) => setState(() => _selectedIndex = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Jelajahi',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_outline),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorit',
          ),
        ],
      ),
    );
  }
}

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final featured = semuaWisata.sublist(0, 3);

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1B6CA8), Color(0xFF0096C7)],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        const Text(
                          '🇮🇩 Wisata Indonesia',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Temukan keindahan Nusantara',
                          style: TextStyle(
                            color: Colors.white.withOpacity(0.85),
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            _StatChip(label: '${semuaWisata.length} Destinasi'),
                            const SizedBox(width: 8),
                            _StatChip(label: '${kotaList.length - 1} Kota'),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
              child: Text(
                '✨ Destinasi Unggulan',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: SizedBox(
              height: 190,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: featured.length,
                itemBuilder: (ctx, i) => _FeaturedCard(wisata: featured[i]),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
              child: Text(
                '🗺️ Pilih Kota',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate((ctx, i) {
                final kota = kotaList.sublist(1)[i];
                return _KotaCard(kota: kota);
              }, childCount: kotaList.length - 1),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 2.4,
                crossAxisSpacing: 8,
                mainAxisSpacing: 8,
              ),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 24)),
        ],
      ),
    );
  }
}

class _StatChip extends StatelessWidget {
  final String label;
  const _StatChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 12),
      ),
    );
  }
}

class _FeaturedCard extends StatelessWidget {
  final Wisata wisata;
  const _FeaturedCard({required this.wisata});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 160,
      margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [wisata.warna, wisata.warna.withOpacity(0.6)],
        ),
        boxShadow: [
          BoxShadow(
            color: wisata.warna.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(wisata.emoji, style: const TextStyle(fontSize: 36)),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  wisata.nama,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  wisata.lokasi,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _KotaCard extends StatelessWidget {
  final String kota;
  const _KotaCard({required this.kota});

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
            Text(kotaEmoji[kota] ?? '📍', style: const TextStyle(fontSize: 22)),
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

class ExplorerPage extends StatefulWidget {
  const ExplorerPage({super.key});

  @override
  State<ExplorerPage> createState() => _ExplorerPageState();
}

class _ExplorerPageState extends State<ExplorerPage> {
  String _selectedKota = 'Semua';

  List<Wisata> get filtered => _selectedKota == 'Semua'
      ? semuaWisata
      : semuaWisata.where((w) => w.kota == _selectedKota).toList();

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
              itemCount: kotaList.length,
              itemBuilder: (ctx, i) {
                final kota = kotaList[i];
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
              itemBuilder: (ctx, i) => _WisataListTile(wisata: filtered[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _WisataListTile extends StatelessWidget {
  final Wisata wisata;
  const _WisataListTile({required this.wisata});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: wisata.warna.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Center(
            child: Text(wisata.emoji, style: const TextStyle(fontSize: 26)),
          ),
        ),
        title: Text(
          wisata.nama,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 2),
            Text(
              wisata.lokasi,
              style: const TextStyle(fontSize: 12, color: Colors.grey),
            ),
            const SizedBox(height: 4),
            Text(wisata.deskripsi, style: const TextStyle(fontSize: 12)),
          ],
        ),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(
            color: wisata.warna.withOpacity(0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            wisata.kota,
            style: TextStyle(
              fontSize: 11,
              color: wisata.warna,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class WisataListPage extends StatelessWidget {
  final String filterKota;
  const WisataListPage({super.key, required this.filterKota});

  @override
  Widget build(BuildContext context) {
    final list = semuaWisata.where((w) => w.kota == filterKota).toList();
    return Scaffold(
      appBar: AppBar(title: Text('Wisata di $filterKota')),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: list.length,
        itemBuilder: (ctx, i) => _WisataListTile(wisata: list[i]),
      ),
    );
  }
}

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Favorit')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text('🤍', style: TextStyle(fontSize: 64)),
            const SizedBox(height: 16),
            Text(
              'Belum ada favorit',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            const Text(
              'Jelajahi destinasi dan tambahkan ke favorit',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
