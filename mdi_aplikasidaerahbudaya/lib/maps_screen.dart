// lib/maps_screen.dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'app_theme.dart';
import 'app_data.dart';
import 'destination_model.dart';
import 'detail_screen.dart';

class StaticMapPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;

    // Base: area hijau muda (tanah/kota)
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h),
        Paint()..color = const Color(0xFFF2EFE9));

    // Laut Jawa atas
    final seaPaint = Paint()..color = const Color(0xFFAAD3DF);
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h * 0.13), seaPaint);

    // Pantai / pesisir (warna sedikit berbeda biar ada kesan transisi)
    canvas.drawRect(Rect.fromLTWH(0, h * 0.11, w, h * 0.04),
        Paint()..color = const Color(0xFFC8E4EE));

    // === AREA HIJAU (taman, sawah) ===
    final green1 = Paint()..color = const Color(0xFFCAE0A0);
    // Taman Simpang Lima area
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.42, h * 0.50, w * 0.13, h * 0.08),
            const Radius.circular(4)),
        green1);
    // Area hijau barat
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.03, h * 0.55, w * 0.10, h * 0.12),
            const Radius.circular(4)),
        green1);
    // Area hijau timur
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.78, h * 0.38, w * 0.09, h * 0.10),
            const Radius.circular(4)),
        green1);
    // Kebun/sawah selatan
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.15, h * 0.78, w * 0.18, h * 0.14),
            const Radius.circular(4)),
        Paint()..color = const Color(0xFFD4E8A8));
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.60, h * 0.80, w * 0.20, h * 0.12),
            const Radius.circular(4)),
        Paint()..color = const Color(0xFFD4E8A8));

    // === AREA PERUMAHAN / BLOK KOTA (warna berbeda-beda) ===
    final residential = Paint()..color = const Color(0xFFE8E0D0);
    final commercial = Paint()..color = const Color(0xFFDDD5C5);
    final dense = Paint()..color = const Color(0xFFD5CDB8);

    // Kota Lama area (padat, warna lebih tua)
    canvas.drawRRect(
        RRect.fromRectAndRadius(
            Rect.fromLTWH(w * 0.52, h * 0.18, w * 0.20, h * 0.16),
            const Radius.circular(3)),
        dense);

    // Blok-blok perumahan variatif
    final buildingRects = [
      [0.03, 0.18, 0.14, 0.10, 0],
      [0.20, 0.17, 0.18, 0.11, 1],
      [0.77, 0.17, 0.20, 0.10, 0],
      [0.03, 0.32, 0.11, 0.09, 1],
      [0.18, 0.32, 0.09, 0.09, 0],
      [0.30, 0.30, 0.16, 0.12, 2],
      [0.75, 0.31, 0.11, 0.09, 1],
      [0.88, 0.30, 0.09, 0.12, 0],
      [0.03, 0.46, 0.14, 0.10, 1],
      [0.20, 0.46, 0.10, 0.10, 0],
      [0.58, 0.46, 0.11, 0.10, 2],
      [0.72, 0.46, 0.12, 0.10, 1],
      [0.87, 0.46, 0.10, 0.10, 0],
      [0.03, 0.62, 0.11, 0.10, 0],
      [0.17, 0.62, 0.16, 0.10, 1],
      [0.36, 0.62, 0.10, 0.10, 2],
      [0.50, 0.62, 0.13, 0.10, 0],
      [0.67, 0.62, 0.10, 0.10, 1],
      [0.80, 0.62, 0.17, 0.10, 0],
      [0.03, 0.76, 0.10, 0.11, 1],
      [0.37, 0.76, 0.10, 0.11, 0],
      [0.50, 0.76, 0.08, 0.11, 2],
      [0.62, 0.76, 0.12, 0.11, 1],
      [0.78, 0.76, 0.09, 0.11, 0],
      [0.90, 0.76, 0.07, 0.11, 1],
    ];
    final paints = [residential, commercial, dense];
    for (final r in buildingRects) {
      canvas.drawRRect(
          RRect.fromRectAndRadius(
              Rect.fromLTWH(
                  w * r[0], h * r[1], w * r[2], h * r[3]),
              const Radius.circular(3)),
          paints[r[4].toInt()]);
    }

    // === SUNGAI BANJIR KANAL ===
    final riverPaint = Paint()
      ..color = const Color(0xFF9DC3CF)
      ..strokeWidth = w * 0.018
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final riverPath = Path()
      ..moveTo(w * 0.32, 0)
      ..cubicTo(w * 0.33, h * 0.2, w * 0.30, h * 0.4, w * 0.28, h * 0.6)
      ..cubicTo(w * 0.26, h * 0.75, w * 0.24, h * 0.88, w * 0.22, h);
    canvas.drawPath(riverPath, riverPaint);

    // Sungai kecil timur
    final river2 = Paint()
      ..color = const Color(0xFF9DC3CF)
      ..strokeWidth = w * 0.010
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final river2Path = Path()
      ..moveTo(w * 0.68, 0)
      ..cubicTo(w * 0.67, h * 0.25, w * 0.70, h * 0.45, w * 0.72, h * 0.65)
      ..lineTo(w * 0.73, h);
    canvas.drawPath(river2Path, river2);

    // === JALAN UTAMA (tebal, kuning muda) ===
    final mainRoad = Paint()
      ..color = const Color(0xFFFAD6A5)
      ..strokeWidth = h * 0.018
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;

    // Jalan Pemuda (horizontal utama tengah)
    canvas.drawLine(Offset(0, h * 0.44), Offset(w, h * 0.44), mainRoad);
    // Jalan Pandanaran (vertikal tengah)
    canvas.drawLine(Offset(w * 0.47, 0), Offset(w * 0.47, h), mainRoad);
    // Jalan arteri selatan
    canvas.drawLine(Offset(0, h * 0.74), Offset(w, h * 0.74), mainRoad);
    // Jalan arteri utara (dekat pantai)
    canvas.drawLine(Offset(0, h * 0.16), Offset(w, h * 0.16), mainRoad);

    // === JALAN SEKUNDER (putih, sedang) ===
    final secRoad = Paint()
      ..color = Colors.white
      ..strokeWidth = h * 0.011
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final secH = [h * 0.29, h * 0.58, h * 0.88];
    for (final y in secH) {
      canvas.drawLine(Offset(0, y), Offset(w, y), secRoad);
    }
    final secV = [w * 0.15, w * 0.63, w * 0.82];
    for (final x in secV) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), secRoad);
    }

    // === JALAN KECIL (putih, tipis) ===
    final smallRoad = Paint()
      ..color = Colors.white.withOpacity(0.85)
      ..strokeWidth = h * 0.006
      ..style = PaintingStyle.stroke;
    final smallH = [h * 0.22, h * 0.36, h * 0.51, h * 0.66, h * 0.81];
    for (final y in smallH) {
      canvas.drawLine(Offset(0, y), Offset(w, y), smallRoad);
    }
    final smallV = [w * 0.08, w * 0.25, w * 0.38, w * 0.55, w * 0.73, w * 0.90];
    for (final x in smallV) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), smallRoad);
    }

    // Label "Laut Jawa"
    _drawText(canvas, 'Laut Jawa', Offset(w * 0.5, h * 0.065),
        color: const Color(0xFF4A7A90), size: 12, italic: true);

    // Label area kota
    _drawText(canvas, 'Kota Lama', Offset(w * 0.62, h * 0.255),
        color: const Color(0xFF666050), size: 9);
    _drawText(canvas, 'Simpang Lima', Offset(w * 0.485, h * 0.545),
        color: const Color(0xFF666050), size: 9);

    // Watermark
    _drawText(canvas, '© OpenStreetMap contributors',
        Offset(w * 0.73, h * 0.975),
        color: const Color(0xFF999999), size: 8);
  }

  void _drawText(Canvas canvas, String text, Offset center,
      {Color color = Colors.black,
      double size = 12,
      bool italic = false}) {
    final tp = TextPainter(
      text: TextSpan(
          text: text,
          style: TextStyle(
              color: color,
              fontSize: size,
              fontStyle: italic ? FontStyle.italic : FontStyle.normal,
              fontWeight: FontWeight.w500)),
      textDirection: TextDirection.ltr,
    )..layout();
    tp.paint(
        canvas, Offset(center.dx - tp.width / 2, center.dy - tp.height / 2));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class MapsScreen extends StatefulWidget {
  const MapsScreen({super.key});

  @override
  State<MapsScreen> createState() => _MapsScreenState();
}

class _MapsScreenState extends State<MapsScreen> {
  Destination? _selected;

  final List<Map<String, dynamic>> _markers = [
    {'name': 'Lawang Sewu', 'lat': -6.9839, 'lng': 110.4108, 'x': 0.52, 'y': 0.58},
    {'name': 'Sam Poo Kong', 'lat': -6.9939, 'lng': 110.3958, 'x': 0.28, 'y': 0.65},
    {'name': 'Kota Lama', 'lat': -6.9649, 'lng': 110.4275, 'x': 0.60, 'y': 0.32},
    {'name': 'Masjid Agung', 'lat': -6.9934, 'lng': 110.4462, 'x': 0.75, 'y': 0.64},
    {'name': 'Gereja Blenduk', 'lat': -6.9638, 'lng': 110.4272, 'x': 0.59, 'y': 0.30},
    {'name': 'Pantai Marina', 'lat': -6.9352, 'lng': 110.3980, 'x': 0.30, 'y': 0.08},
  ];

  void _openMaps(Map<String, dynamic> marker) async {
    final url = Uri.parse(
      'https://www.openstreetmap.org/?mlat=${marker['lat']}&mlon=${marker['lng']}&zoom=16',
    );
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text(
          'Nggon Semarang 🗺️',
          style: GoogleFonts.nunito(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: AppColors.textDark,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Column(
        children: [
          Expanded(
            child: Stack(
              children: [
                // Peta statis CustomPaint
                CustomPaint(
                  painter: StaticMapPainter(),
                  child: const SizedBox.expand(),
                ),

                // Marker destinasi
                ..._markers.map((marker) {
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      final x = constraints.maxWidth * marker['x'];
                      final y = constraints.maxHeight * marker['y'];
                      final isSelected = _selected?.name == marker['name'];
                      return Positioned(
                        left: x - 50,
                        top: y - 20,
                        child: GestureDetector(
                          onTap: () {
                            setState(() {
                              final dest = AppData.destinations.firstWhere(
                                (d) => d.name == marker['name'],
                                orElse: () => AppData.destinations.first,
                              );
                              _selected = dest;
                            });
                          },
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 5),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.primaryOrange
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(10),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.2),
                                  blurRadius: 6,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                              border: Border.all(
                                color: isSelected
                                    ? AppColors.primaryOrange
                                    : AppColors.dividerColor,
                                width: 1.5,
                              ),
                            ),
                            child: Text(
                              marker['name'].split(' ').take(2).join(' '),
                              style: GoogleFonts.nunito(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: isSelected
                                    ? Colors.white
                                    : AppColors.textDark,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }),

                // Tombol buka di OpenStreetMap
                if (_selected != null)
                  Positioned(
                    top: 16,
                    right: 16,
                    child: GestureDetector(
                      onTap: () {
                        final marker = _markers.firstWhere(
                          (m) => m['name'] == _selected!.name,
                          orElse: () => _markers.first,
                        );
                        _openMaps(marker);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: AppColors.primaryOrange,
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 6,
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.open_in_new,
                                color: Colors.white, size: 14),
                            const SizedBox(width: 4),
                            Text(
                              'Buka Maps',
                              style: GoogleFonts.nunito(
                                color: Colors.white,
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),

          // Card destinasi yang dipilih
          if (_selected != null)
            Container(
              margin: const EdgeInsets.all(16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 16,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      _selected!.imageUrl,
                      width: 70,
                      height: 70,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        width: 70,
                        height: 70,
                        color: AppColors.backgroundGrey,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _selected!.name,
                          style: GoogleFonts.nunito(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(Icons.star,
                                color: AppColors.starColor, size: 14),
                            const SizedBox(width: 3),
                            Text('${_selected!.rating}',
                                style: GoogleFonts.nunito(fontSize: 12)),
                            const SizedBox(width: 8),
                            const Icon(Icons.location_on_outlined,
                                color: AppColors.primaryOrange, size: 14),
                            Text('${_selected!.distance} km',
                                style: GoogleFonts.nunito(
                                    fontSize: 12,
                                    color: AppColors.primaryOrange)),
                          ],
                        ),
                        const SizedBox(height: 6),
                        ElevatedButton(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  DetailScreen(destination: _selected!),
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primaryOrange,
                            foregroundColor: Colors.white,
                            minimumSize: const Size(100, 30),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text('Lihat Detail',
                              style: GoogleFonts.nunito(
                                  fontSize: 12, fontWeight: FontWeight.w700)),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20),
                    onPressed: () => setState(() => _selected = null),
                  ),
                ],
              ),
            ),

          // List destinasi horizontal
          Container(
            color: Colors.white,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                  child: Text('Destinasi Terdekat',
                      style: GoogleFonts.nunito(
                          fontSize: 15, fontWeight: FontWeight.w700)),
                ),
                SizedBox(
                  height: 72,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: AppData.destinations.length,
                    itemBuilder: (_, i) {
                      final d = AppData.destinations[i];
                      final isSelected = _selected?.id == d.id;
                      return GestureDetector(
                        onTap: () => setState(() => _selected = d),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin:
                              const EdgeInsets.only(right: 10, bottom: 12),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? AppColors.primaryOrange
                                : Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isSelected
                                  ? AppColors.primaryOrange
                                  : AppColors.dividerColor,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color:
                                    Colors.black.withValues(alpha: 0.05),
                                blurRadius: 6,
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: Image.network(
                                  d.imageUrl,
                                  width: 40,
                                  height: 40,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    width: 40,
                                    height: 40,
                                    color: AppColors.backgroundGrey,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                mainAxisAlignment:
                                    MainAxisAlignment.center,
                                children: [
                                  Text(d.name,
                                      style: GoogleFonts.nunito(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w700,
                                          color: isSelected
                                              ? Colors.white
                                              : AppColors.textDark)),
                                  Text('${d.distance} km',
                                      style: GoogleFonts.nunito(
                                          fontSize: 11,
                                          color: isSelected
                                              ? Colors.white70
                                              : AppColors.textGrey)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}