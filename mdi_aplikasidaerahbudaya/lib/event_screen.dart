// lib/screens/event_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_theme.dart';

class EventScreen extends StatelessWidget {
  const EventScreen({super.key});

  final List<Map<String, dynamic>> events = const [
    {
      'title': 'Festival Dugderan 2026',
      'date': '12 Mei 2026',
      'loc': 'Alun-alun Semarang',
      'img':
          'https://images.pexels.com/photos/35444500/pexels-photo-35444500.jpeg',
      'desc':
          'Festival tahunan menyambut Ramadan dengan pawai budaya, pertunjukan seni, dan pasar malam yang meriah di pusat kota Semarang.',
      'category': 'Budaya',
      'color': 0xFFFF6B35,
      'time': '08:00 - 22:00 WIB',
      'price': 'Gratis',
    },
    {
      'title': 'Perayaan Cap Gomeh',
      'date': '15 Feb 2026',
      'loc': 'Kawasan Pecinan',
      'img':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRE5eXhkheZeU9YApkdu20TC2D9XqRaY3gP0Q&s',
      'desc':
          'Perayaan hari ke-15 Tahun Baru Imlek dengan berbagai pertunjukan barongsai, lampion, dan kuliner khas Tionghoa.',
      'category': 'Tradisi',
      'color': 0xFFE91E63,
      'time': '10:00 - 23:00 WIB',
      'price': 'Gratis',
    },
    {
      'title': 'Semarang Night Carnival',
      'date': '20 Jun 2026',
      'loc': 'Jl. Pandanaran',
      'img':
          'https://images.pexels.com/photos/15658307/pexels-photo-15658307.jpeg',
      'desc':
          'Karnaval malam spektakuler dengan kostum budaya nusantara, pertunjukan musik, dan lampu hias sepanjang jalan utama kota.',
      'category': 'Seni',
      'color': 0xFF9C27B0,
      'time': '18:00 - 24:00 WIB',
      'price': 'Rp 25.000',
    },
    {
      'title': 'Festival Kuliner Semarang',
      'date': '5 Jul 2026',
      'loc': 'PRPP Semarang',
      'img':
          'https://images.unsplash.com/flagged/photo-1580395575523-f5400e6af37e?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxzZWFyY2h8OHx8RkVTVElWQUwlMjBLVUxJTkVSfGVufDB8fDB8fHww',
      'desc':
          'Festival kuliner terbesar di Jawa Tengah menghadirkan ratusan stand makanan khas dari seluruh penjuru Semarang dan sekitarnya.',
      'category': 'Kuliner',
      'color': 0xFF4CAF50,
      'time': '10:00 - 21:00 WIB',
      'price': 'Rp 15.000',
    },
    {
      'title': 'Kota Lama Heritage Walk',
      'date': 'Setiap Minggu',
      'loc': 'Kota Lama Semarang',
      'img':
          'https://images.pexels.com/photos/17802005/pexels-photo-17802005.jpeg',
      'desc':
          'Wisata jalan kaki dipandu oleh pemandu profesional mengelilingi gedung-gedung bersejarah era kolonial Belanda di Kota Lama.',
      'category': 'Wisata',
      'color': 0xFF2196F3,
      'time': '07:00 - 10:00 WIB',
      'price': 'Rp 50.000',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Tidak pakai Scaffold — sudah ada di MainNavigation
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          expandedHeight: 140,
          pinned: true,
          backgroundColor: Colors.white,
          elevation: 0,
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [AppColors.primaryOrange, Color(0xFFFFB74D)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '📅 Event & Festival',
                        style: GoogleFonts.nunito(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Budaya Semarang',
                        style: GoogleFonts.nunito(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        '${events.length} event menarik menantimu!',
                        style: GoogleFonts.nunito(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          title: const SizedBox(),
        ),

        SliverPadding(
          // Padding bottom 100 agar item terakhir tidak ketutup navbar
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate((context, index) {
              final e = events[index];
              return GestureDetector(
                onTap: () => _showDetail(context, e),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.07),
                        blurRadius: 16,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Stack(
                        children: [
                          ClipRRect(
                            borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                            child: Image.network(
                              e['img'],
                              height: 180,
                              width: double.infinity,
                              fit: BoxFit.cover,
                              errorBuilder: (_, __, ___) => Container(
                                height: 180,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(e['color']).withValues(alpha: 0.3),
                                      Color(e['color']).withValues(alpha: 0.1),
                                    ],
                                  ),
                                  borderRadius: const BorderRadius.vertical(
                                    top: Radius.circular(20),
                                  ),
                                ),
                                child: Icon(
                                  Icons.event,
                                  size: 60,
                                  color: Color(e['color']),
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 12,
                            left: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Color(e['color']),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                e['category'],
                                style: GoogleFonts.nunito(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                          Positioned(
                            top: 12,
                            right: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                e['price'],
                                style: GoogleFonts.nunito(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              e['title'],
                              style: GoogleFonts.nunito(
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: [
                                Icon(
                                  Icons.calendar_today_outlined,
                                  size: 14,
                                  color: Colors.grey[500],
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  e['date'],
                                  style: GoogleFonts.nunito(
                                    color: Colors.grey[600],
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Icon(
                                  Icons.access_time_outlined,
                                  size: 14,
                                  color: Colors.grey[500],
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  e['time'],
                                  style: GoogleFonts.nunito(
                                    color: Colors.grey[600],
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Row(
                              children: [
                                const Icon(
                                  Icons.location_on_outlined,
                                  size: 14,
                                  color: AppColors.primaryOrange,
                                ), // Icon
                                const SizedBox(width: 6),
                                Text(
                                  e['loc'],
                                  style: GoogleFonts.nunito(
                                    color: AppColors.primaryOrange,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Text(
                              e['desc'],
                              style: GoogleFonts.nunito(
                                color: Colors.grey[600],
                                fontSize: 13,
                                height: 1.5,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Selengkapnya →',
                                  style: GoogleFonts.nunito(
                                    color: Color(e['color']),
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Color(
                                      e['color'],
                                    ).withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    Icons.bookmark_outline,
                                    color: Color(e['color']),
                                    size: 18,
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
              );
            }, childCount: events.length),
          ),
        ),
      ],
    );
  }

  void _showDetail(BuildContext context, Map<String, dynamic> e) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (_, controller) => Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: ListView(
            controller: controller,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                child: Image.network(
                  e['img'],
                  height: 240,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) => Container(
                    height: 240,
                    color: Color(e['color']).withValues(alpha: 0.15),
                    child: Icon(
                      Icons.event,
                      size: 80,
                      color: Color(e['color']),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Color(e['color']).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        e['category'],
                        style: GoogleFonts.nunito(
                          color: Color(e['color']),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      e['title'],
                      style: GoogleFonts.nunito(
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 16),
                    _DetailRow(
                      icon: Icons.calendar_today_outlined,
                      text: e['date'],
                      color: Color(e['color']),
                    ),
                    const SizedBox(height: 8),
                    _DetailRow(
                      icon: Icons.access_time_outlined,
                      text: e['time'],
                      color: Color(e['color']),
                    ),
                    const SizedBox(height: 8),
                    _DetailRow(
                      icon: Icons.location_on_outlined,
                      text: e['loc'],
                      color: Color(e['color']),
                    ),
                    const SizedBox(height: 8),
                    _DetailRow(
                      icon: Icons.payments_outlined,
                      text: e['price'],
                      color: Colors.green,
                    ),
                    const SizedBox(height: 20),
                    Text(
                      'Tentang Event',
                      style: GoogleFonts.nunito(
                        fontSize: 16,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      e['desc'],
                      style: GoogleFonts.nunito(
                        color: Colors.grey[700],
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => Navigator.pop(context),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(e['color']),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                          elevation: 0,
                        ),
                        child: Text(
                          'Tambah ke Kalender',
                          style: GoogleFonts.nunito(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;
  const _DetailRow({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: color, size: 18),
        const SizedBox(width: 10),
        Text(
          text,
          style: GoogleFonts.nunito(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.grey[800],
          ),
        ),
      ],
    );
  }
}
