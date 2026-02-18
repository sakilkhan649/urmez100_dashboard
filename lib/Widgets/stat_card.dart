import 'package:flutter/material.dart';
import 'app_text.dart';
import 'svg_icon.dart';

class StatCard extends StatelessWidget {
  final IconData? icon;
  final String? svgAsset;
  final Color color;
  final String title;
  final String value;
  final String delta;
  const StatCard({
    super.key,
    this.icon,
    this.svgAsset,
    required this.color,
    required this.title,
    required this.value,
    required this.delta,
  });
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                decoration: BoxDecoration(
                  color: color.withOpacity(0.12),
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: const EdgeInsets.all(10),
                child: svgAsset != null
                    ? SvgIcon(asset: svgAsset!, size: 20, color: color)
                    : Icon(icon, color: color),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: AppText(
                  title,
                  fontSize: 12,
                  color: color,
                  fontWeight: FontWeight.w600,
                ),
              ),
              AppText(
                delta,
                fontSize: 12,
                color: Colors.green,
                fontWeight: FontWeight.w600,
              ),
            ],
          ),
          const SizedBox(height: 10),
          AppText(value, fontSize: 22, fontWeight: FontWeight.w700),
        ],
      ),
    );
  }
}
