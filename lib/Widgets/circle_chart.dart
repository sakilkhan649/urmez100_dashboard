import 'package:flutter/material.dart';
import 'app_text.dart';

class CircleChart extends StatelessWidget {
  final Map<String, double> data;
  final List<Color> colors;
  final String title;
  final String filterLabel;
  final void Function(String)? onFilterChange;
  const CircleChart({
    super.key,
    required this.data,
    required this.colors,
    this.title = 'Watchlist Status',
    this.filterLabel = 'This Week',
    this.onFilterChange,
  });
  @override
  Widget build(BuildContext context) {
    final entries = data.entries.toList();
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: AppText(
                  title,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (v) => onFilterChange?.call(v),
                itemBuilder: (context) {
                  const days = [
                    'Monday',
                    'Tuesday',
                    'Wednesday',
                    'Thursday',
                    'Friday',
                    'Saturday',
                    'Sunday',
                  ];
                  return days
                      .map(
                        (d) => PopupMenuItem<String>(value: d, child: Text(d)),
                      )
                      .toList();
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 6,
                    horizontal: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AppText(filterLabel, fontSize: 12, color: Colors.black54),
                      const SizedBox(width: 6),
                      const Icon(
                        Icons.keyboard_arrow_down_rounded,
                        size: 16,
                        color: Colors.black54,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LayoutBuilder(
            builder: (context, constraints) {
              final w = constraints.maxWidth;
              final size = w < 280
                  ? 120.0
                  : w < 340
                  ? 140.0
                  : 160.0;
              return Center(
                child: SizedBox(
                  height: size,
                  width: size,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: CustomPaint(
                          painter: _PiePainter(
                            values: [
                              data['Horror'] ?? 0,
                              data['Drama'] ?? 0,
                              data['Action'] ?? 0,
                            ],
                            colors: [colors[2], colors[1], colors[0]],
                          ),
                        ),
                      ),
                      Positioned(
                        left: -8,
                        top: size * 0.19,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 24,
                                  height: 1,
                                  color: Colors.grey.shade400,
                                ),
                                Container(
                                  width: 1,
                                  height: 10,
                                  color: Colors.grey.shade400,
                                ),
                              ],
                            ),
                            const SizedBox(width: 6),
                            const AppText(
                              '30%',
                              fontSize: 12,
                              color: Colors.black45,
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        left: -8,
                        top: size * 0.5,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Column(
                              children: [
                                Container(
                                  width: 24,
                                  height: 1,
                                  color: Colors.grey.shade400,
                                ),
                                Container(
                                  width: 1,
                                  height: 10,
                                  color: Colors.grey.shade400,
                                ),
                              ],
                            ),
                            const SizedBox(width: 6),
                            const AppText(
                              '20%',
                              fontSize: 12,
                              color: Colors.black45,
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        right: -8,
                        top: size * 0.42,
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const AppText(
                              '50%',
                              fontSize: 12,
                              color: Colors.black87,
                            ),
                            const SizedBox(width: 6),
                            Column(
                              children: [
                                Container(
                                  width: 24,
                                  height: 1,
                                  color: Colors.grey.shade400,
                                ),
                                Container(
                                  width: 1,
                                  height: 10,
                                  color: Colors.grey.shade400,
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
            },
          ),
          const SizedBox(height: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(entries.length, (i) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 12,
                      decoration: BoxDecoration(
                        color: colors[i],
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 10),
                    AppText(entries[i].key),
                  ],
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

class _PiePainter extends CustomPainter {
  final List<double> values;
  final List<Color> colors;
  _PiePainter({required this.values, required this.colors});
  @override
  void paint(Canvas canvas, Size size) {
    final total = values.fold<double>(0, (p, e) => p + e);
    double start = -90;
    final rect = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2),
      width: size.width,
      height: size.height,
    );
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 22;
    const gapDeg = 4.0;
    for (int i = 0; i < values.length; i++) {
      final fullSweep = 360 * (values[i] / total);
      final sweep = (fullSweep - gapDeg).clamp(0.0, 360.0);
      paint.color = colors[i];
      canvas.drawArc(
        rect,
        _deg2rad(start + gapDeg / 2),
        _deg2rad(sweep),
        false,
        paint,
      );
      start += fullSweep;
    }
  }

  double _deg2rad(double deg) => deg * 3.1415926535 / 180;
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
