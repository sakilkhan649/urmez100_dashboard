import 'package:flutter/material.dart';
import 'package:uremz100_dashboard/Utils/images.dart';
import 'app_text.dart';

class TopBar extends StatelessWidget {
  final String title;
  const TopBar({super.key, required this.title});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      decoration: const BoxDecoration(color: Colors.white),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText('Dashboard Overview', fontSize: 12, color: Colors.black54),
                const SizedBox(height: 4),
                AppText(title, fontSize: 22, fontWeight: FontWeight.w700),
              ],
            ),
          ),
          Row(
            children: [
              Stack(
                children: [
                  const Icon(Icons.notifications_none, size: 24),
                  Positioned(
                    right: 0,
                    top: 0,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(color: Colors.red, borderRadius: BorderRadius.circular(7)),
                      alignment: Alignment.center,
                      child: const AppText('2', fontSize: 9, color: Colors.white),
                    ),
                  )
                ],
              ),
              const SizedBox(width: 16),
              CircleAvatar(radius: 16, backgroundImage: AssetImage(AppImages.profile_image)),
              const SizedBox(width: 8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  AppText('Ibrahim', fontSize: 12, fontWeight: FontWeight.w600),
                  AppText('Admin', fontSize: 10, color: Colors.black54),
                ],
              ),
              const SizedBox(width: 6),
              const Icon(Icons.keyboard_arrow_down),
            ],
          )
        ],
      ),
    );
  }
}
