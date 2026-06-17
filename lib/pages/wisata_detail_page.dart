import 'package:flutter/material.dart';
import 'package:wisata_indonesia/services/auth_service.dart';
import '../models/wisata_model.dart';
import '../services/favorite_service.dart';

class WisataDetailPage extends StatefulWidget {
  final Wisata wisata;
  const WisataDetailPage({super.key, required this.wisata});

  @override
  State<WisataDetailPage> createState() => _WisataDetailPageState();
}

class _WisataDetailPageState extends State<WisataDetailPage> {
  late bool _isFavorite;

  @override
  void initState() {
    super.initState();
    _isFavorite = FavoriteService.isFavorite(widget.wisata.nama);
  }

  void _toggleFavorite() async {
    await FavoriteService.toggle(widget.wisata.nama);
    setState(
      () => _isFavorite = FavoriteService.isFavorite(widget.wisata.nama),
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          _isFavorite ? '❤️ Ditambahkan ke favorit' : '🤍 Dihapus dari favorit',
        ),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final wisata = widget.wisata;

    return Scaffold(
      backgroundColor: theme.colorScheme.surface,
      body: CustomScrollView(
        slivers: [
          // ── Header ──
          SliverAppBar(
            expandedHeight: 280,
            pinned: true,
            stretch: true,
            iconTheme: const IconThemeData(color: Colors.white),
            backgroundColor: wisata.warna,
            // Tombol favorite di kanan atas
            actions: AuthService.isAdmin
                ? []
                : [
                    IconButton(
                      onPressed: _toggleFavorite,
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        child: Icon(
                          _isFavorite ? Icons.favorite : Icons.favorite_border,
                          key: ValueKey(_isFavorite),
                          color: _isFavorite ? Colors.red : Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                  ],
            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              background: Stack(
                fit: StackFit.expand,
                children: [
                  wisata.imageUrl.isNotEmpty
                      ? Image.network(
                          wisata.imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              _GradientHeader(wisata: wisata),
                        )
                      : _GradientHeader(wisata: wisata),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Colors.black54],
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 16,
                    left: 16,
                    right: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${wisata.emoji} ${wisata.nama}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Row(
                          children: [
                            const Icon(
                              Icons.location_on,
                              color: Colors.white70,
                              size: 14,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              wisata.lokasi,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 13,
                              ),
                            ),
                            const Spacer(),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.amber,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.star,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    wisata.rating.toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Info Cepat ──
                  Row(
                    children: [
                      _InfoCard(
                        icon: Icons.access_time,
                        label: 'Jam Buka',
                        value: wisata.jamBuka,
                        color: wisata.warna,
                      ),
                      const SizedBox(width: 8),
                      _InfoCard(
                        icon: Icons.confirmation_number_outlined,
                        label: 'Tiket',
                        value: wisata.tiketMasuk,
                        color: wisata.warna,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _InfoCard(
                        icon: Icons.wb_sunny_outlined,
                        label: 'Cuaca',
                        value: wisata.cuaca,
                        color: wisata.warna,
                      ),
                      const SizedBox(width: 8),
                      _InfoCard(
                        icon: Icons.calendar_month_outlined,
                        label: 'Best Time',
                        value: wisata.bestTime,
                        color: wisata.warna,
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  // ── Deskripsi ──
                  _SectionTitle(title: '📖 Tentang Tempat Ini'),
                  const SizedBox(height: 8),
                  Text(
                    wisata.deskripsi,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: Colors.black87,
                    ),
                  ),

                  // ── Galeri Foto ──
                  if (wisata.galeri.isNotEmpty) ...[
                    const SizedBox(height: 20),
                    _SectionTitle(title: '📸 Galeri Foto'),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 180,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: wisata.galeri.length,
                        itemBuilder: (ctx, i) => GestureDetector(
                          onTap: () =>
                              _bukaFotoFullscreen(context, wisata.galeri, i),
                          child: Container(
                            width: 240,
                            margin: EdgeInsets.only(
                              right: i < wisata.galeri.length - 1 ? 10 : 0,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: Colors.grey[200],
                            ),
                            clipBehavior: Clip.antiAlias,
                            child: Image.network(
                              wisata.galeri[i],
                              fit: BoxFit.cover,
                              loadingBuilder: (_, child, progress) {
                                if (progress == null) return child;
                                return Center(
                                  child: CircularProgressIndicator(
                                    value: progress.expectedTotalBytes != null
                                        ? progress.cumulativeBytesLoaded /
                                              progress.expectedTotalBytes!
                                        : null,
                                    strokeWidth: 2,
                                  ),
                                );
                              },
                              errorBuilder: (_, __, ___) => Container(
                                color: wisata.warna.withOpacity(0.1),
                                child: Center(
                                  child: Text(
                                    wisata.emoji,
                                    style: const TextStyle(fontSize: 40),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${wisata.galeri.length} foto tersedia • Tap untuk perbesar',
                      style: TextStyle(fontSize: 11, color: Colors.grey[500]),
                    ),
                  ],

                  const SizedBox(height: 20),

                  // ── Tips Wisata ──
                  if (wisata.tipsWisata.isNotEmpty) ...[
                    _SectionTitle(title: '💡 Tips Wisata'),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.amber.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.amber.shade200),
                      ),
                      child: Text(
                        wisata.tipsWisata,
                        style: const TextStyle(fontSize: 13, height: 1.6),
                      ),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // ── Fasilitas ──
                  if (wisata.fasilitas.isNotEmpty) ...[
                    _SectionTitle(title: '🏨 Fasilitas'),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: wisata.fasilitas
                          .map(
                            (f) => Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: wisata.warna.withOpacity(0.1),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: wisata.warna.withOpacity(0.3),
                                ),
                              ),
                              child: Text(
                                f,
                                style: TextStyle(
                                  fontSize: 12,
                                  color: wisata.warna,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          )
                          .toList(),
                    ),
                    const SizedBox(height: 20),
                  ],

                  // ── Info Tambahan ──
                  _SectionTitle(title: 'ℹ️ Informasi Tambahan'),
                  const SizedBox(height: 10),
                  _InfoRow(
                    icon: Icons.language,
                    label: 'Bahasa',
                    value: wisata.bahasa,
                  ),
                  if (wisata.walikota.isNotEmpty)
                    _InfoRow(
                      icon: Icons.person_outlined,
                      label: 'Pejabat Daerah',
                      value: wisata.walikota,
                    ),
                  if (wisata.latitude != 0.0)
                    _InfoRow(
                      icon: Icons.map_outlined,
                      label: 'Koordinat',
                      value:
                          '${wisata.latitude.toStringAsFixed(4)}, ${wisata.longitude.toStringAsFixed(4)}',
                    ),

                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _bukaFotoFullscreen(
    BuildContext context,
    List<String> galeri,
    int index,
  ) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            _FotoFullscreenPage(galeri: galeri, initialIndex: index),
      ),
    );
  }
}

// ── Fullscreen viewer ──
class _FotoFullscreenPage extends StatefulWidget {
  final List<String> galeri;
  final int initialIndex;
  const _FotoFullscreenPage({required this.galeri, required this.initialIndex});

  @override
  State<_FotoFullscreenPage> createState() => _FotoFullscreenPageState();
}

class _FotoFullscreenPageState extends State<_FotoFullscreenPage> {
  late final PageController _controller;
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    _controller = PageController(initialPage: widget.initialIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          '${_currentIndex + 1} / ${widget.galeri.length}',
          style: const TextStyle(color: Colors.white),
        ),
      ),
      body: PageView.builder(
        controller: _controller,
        itemCount: widget.galeri.length,
        onPageChanged: (i) => setState(() => _currentIndex = i),
        itemBuilder: (ctx, i) => InteractiveViewer(
          child: Center(
            child: Image.network(
              widget.galeri[i],
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => const Icon(
                Icons.broken_image,
                color: Colors.white54,
                size: 60,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── Widget helpers ──
class _GradientHeader extends StatelessWidget {
  final Wisata wisata;
  const _GradientHeader({required this.wisata});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [wisata.warna, wisata.warna.withOpacity(0.6)],
        ),
      ),
      child: Center(
        child: Text(wisata.emoji, style: const TextStyle(fontSize: 80)),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _InfoCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: color.withOpacity(0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withOpacity(0.2)),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 18),
            const SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(fontSize: 10, color: Colors.grey[600]),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      color: color,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(
        context,
      ).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 18, color: Colors.grey[600]),
          const SizedBox(width: 10),
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(color: Colors.grey[600], fontSize: 13),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }
}
