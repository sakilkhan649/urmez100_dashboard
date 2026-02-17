import 'package:flutter/material.dart';
import 'app_text.dart';

class ContentRow extends StatelessWidget {
  final String title;
  final String subtitle;
  final String type;
  final String category;
  final String genre;
  final String status;
  final String views;
  final String thumbnail;
  const ContentRow({
    super.key,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.category,
    required this.genre,
    required this.status,
    required this.views,
    required this.thumbnail,
  });
  @override
  Widget build(BuildContext context) {
    final isPublished = status.toLowerCase() == 'published';
    return Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: Image.asset(
            thumbnail,
            width: 56,
            height: 36,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) => Container(
              width: 56,
              height: 36,
              decoration: BoxDecoration(
                color: Colors.grey.shade300,
                borderRadius: BorderRadius.circular(6),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          flex: 2,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(title, fontSize: 13, fontWeight: FontWeight.w600),
              const SizedBox(height: 2),
              AppText(subtitle, fontSize: 12, color: Colors.black54),
            ],
          ),
        ),
        Expanded(child: AppText(type, fontSize: 12, color: Colors.black54)),
        Expanded(child: _badge(category)),
        Expanded(child: AppText(genre, fontSize: 12, color: Colors.black54)),
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
              decoration: BoxDecoration(
                color: isPublished
                    ? Colors.green.withOpacity(0.12)
                    : Colors.orange.withOpacity(0.12),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    isPublished ? Icons.check_circle : Icons.pending,
                    size: 16,
                    color: isPublished ? Colors.green : Colors.orange,
                  ),
                  const SizedBox(width: 6),
                  AppText(
                    status,
                    fontSize: 12,
                    color: isPublished ? Colors.green : Colors.orange,
                  ),
                ],
              ),
            ),
          ),
        ),
        SizedBox(
          width: 70,
          child: Align(
            alignment: Alignment.centerRight,
            child: AppText(views, fontSize: 12, color: Colors.indigo),
          ),
        ),
      ],
    );
  }

  Widget _badge(String text) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
        decoration: BoxDecoration(
          color: Colors.blueGrey.withOpacity(0.12),
          borderRadius: BorderRadius.circular(20),
        ),
        child: AppText(text, fontSize: 12, color: Colors.blueGrey),
      ),
    );
  }
}
