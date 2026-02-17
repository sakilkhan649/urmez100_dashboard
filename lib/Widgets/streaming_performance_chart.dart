import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class StreamingPerformanceChart extends StatelessWidget {
  const StreamingPerformanceChart({super.key});
  @override
  Widget build(BuildContext context) {
    final values = [52, 60, 35, 20, 30, 62, 55, 52, 85, 72, 58, 60];
    final months = const ['Jan','Feb','Mar','Apr','May','Jun','Jul','Aug','Sep','Oct','Nov','Dec'];
    final spots = List.generate(values.length, (i) => FlSpot(i.toDouble(), values[i].toDouble()));
    return LayoutBuilder(
      builder: (context, constraints) {
        const leftPad = 40.0;
        const bottomPad = 24.0;
        const topPad = 8.0;
        final chartW = (constraints.maxWidth - leftPad).clamp(0.0, double.infinity);
        final chartH = (constraints.maxHeight - bottomPad - topPad).clamp(0.0, double.infinity);
        final julyIndex = 6;
        final fx = julyIndex / 11.0;
        final x = leftPad + chartW * fx;
        final fy = values[julyIndex] / 100.0;
        final y = topPad + chartH * (1 - fy);
        return Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: 11,
                  minY: 0,
                  maxY: 100,
                  gridData: FlGridData(
                    show: true,
                    horizontalInterval: 25,
                    getDrawingHorizontalLine: (v) => FlLine(color: Colors.grey.shade300, strokeWidth: 1),
                    verticalInterval: 1,
                    getDrawingVerticalLine: (v) => FlLine(color: Colors.grey.shade200, strokeWidth: 1),
                  ),
                  titlesData: FlTitlesData(
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 25,
                        getTitlesWidget: (v, m) => Padding(
                          padding: const EdgeInsets.only(right: 8),
                          child: Text(
                            v == 0 ? '0' : v == 25 ? '25k' : v == 50 ? '50k' : v == 75 ? '75k' : v == 100 ? '100k' : '',
                            style: const TextStyle(fontSize: 10, color: Colors.black54),
                          ),
                        ),
                        reservedSize: leftPad,
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        getTitlesWidget: (v, m) {
                          final i = v.toInt();
                          return Padding(
                            padding: const EdgeInsets.only(top: 4),
                            child: Text(
                              i >= 0 && i < months.length ? months[i] : '',
                              style: const TextStyle(fontSize: 10, color: Colors.black54),
                            ),
                          );
                        },
                        reservedSize: bottomPad,
                      ),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      color: Colors.orange,
                      barWidth: 3,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, bar, index) {
                          final isJuly = index == julyIndex;
                          return FlDotCirclePainter(
                            radius: isJuly ? 4 : 0,
                            color: Colors.orange,
                            strokeWidth: 0,
                            strokeColor: Colors.transparent,
                          );
                        },
                      ),
                      belowBarData: BarAreaData(show: false),
                    ),
                  ],
                  borderData: FlBorderData(show: false),
                ),
              ),
            ),
            Positioned(
              left: x - 0.5,
              top: topPad,
              child: CustomPaint(
                size: Size(1, chartH),
                painter: _DashLinePainter(),
              ),
            ),
            Positioned(
              left: x - 23,
              top: y - 32,
              child: Container(
                width: 46,
                height: 18,
                decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(6)),
                alignment: Alignment.center,
                child: const Text('50.5k', style: TextStyle(fontSize: 10, color: Colors.white)),
              ),
            ),
          ],
        );
      },
    );
  }
}

class _DashLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = Colors.grey..strokeWidth = 1;
    double y = 0;
    while (y < size.height) {
      canvas.drawLine(Offset(0, y), Offset(0, y + 4), paint);
      y += 8;
    }
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
