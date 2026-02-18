import 'package:flutter/material.dart';
import 'package:uremz100_dashboard/Utils/images.dart';
import 'app_text.dart';

class TopBar extends StatelessWidget {
  final String title;
  final VoidCallback? onMenuTap;
  const TopBar({super.key, required this.title, this.onMenuTap});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          if (onMenuTap != null)
            Padding(
              padding: const EdgeInsets.only(right: 12),
              child: IconButton(
                onPressed: onMenuTap,
                icon: const Icon(Icons.menu, color: Colors.black87),
              ),
            ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  'Dashboard Overview',
                  fontSize: 14,
                  color: Colors.grey.shade500,
                ),
                const SizedBox(height: 4),
                AppText(title, fontSize: 24, fontWeight: FontWeight.w800),
              ],
            ),
          ),
          Row(
            children: [
              Stack(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(4.0),
                    child: Icon(
                      Icons.notifications_none,
                      size: 28,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  Positioned(
                    right: 4,
                    top: 4,
                    child: Container(
                      width: 10,
                      height: 10,
                      decoration: const BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                      alignment: Alignment.center,
                      child: const AppText(
                        '2',
                        fontSize: 7,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 24),
              CircleAvatar(
                radius: 20,
                backgroundImage: AssetImage(AppImages.profile_image),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  AppText('Ibrahim', fontSize: 14, fontWeight: FontWeight.w700),
                  AppText('Admin', fontSize: 12, color: Colors.black54),
                ],
              ),
              const SizedBox(width: 8),
              const Icon(Icons.keyboard_arrow_down, color: Colors.black54),
            ],
          ),
        ],
      ),
    );
  }
}
