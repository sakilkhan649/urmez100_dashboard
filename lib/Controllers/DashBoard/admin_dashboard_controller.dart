import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:uremz100_dashboard/Utils/images.dart';

class StatItem {
  final IconData? icon;
  final String? svgAsset;
  final String title;
  final String value;
  final String delta;
  final Color color;
  StatItem(
    this.icon,
    this.title,
    this.value,
    this.delta,
    this.color, {
    this.svgAsset,
  });
}

class ContentItem {
  final String title;
  final String subtitle;
  final String type;
  final String category;
  final String genre;
  final String status;
  final String views;
  final String thumbnail;
  ContentItem({
    required this.title,
    required this.subtitle,
    required this.type,
    required this.category,
    required this.genre,
    required this.status,
    required this.views,
    required this.thumbnail,
  });
}

class AdminDashboardController extends GetxController {
  final selectedIndex = 0.obs;
  final selectedRange = Rxn<DateTimeRange>();
  final dateLabel = 'Last Year'.obs;
  final selectedDate = Rxn<DateTime>();
  final watchlistDayLabel = 'This Week'.obs;
  final stats = <StatItem>[
    StatItem(
      Icons.group,
      'Total Users',
      '12,450',
      '+0.5%',
      Colors.indigo,
      svgAsset: 'assets/icons/total_users_icon.svg',
    ),
    StatItem(
      Icons.attach_money,
      'Total Revenue',
      '\$4,367',
      '+0.5%',
      Colors.green,
      svgAsset: 'assets/icons/total_revenue_icon.svg',
    ),
    StatItem(
      Icons.video_library,
      'Total Content',
      '540',
      '+0.5%',
      Colors.orange,
      svgAsset: 'assets/icons/total_content_icon.svg',
    ),
    StatItem(
      Icons.subscriptions,
      'Total Subscribe',
      '780',
      '+0.5%',
      Colors.pink,
      svgAsset: 'assets/icons/total_subscribe_icon.svg',
    ),
  ].obs;

  final watchlist = {'Action': 0.5, 'Drama': 0.2, 'Horror': 0.3}.obs;

  final contents = <ContentItem>[
    ContentItem(
      title: 'The Originals',
      subtitle: 'Age Gap',
      type: 'Movie',
      category: 'VIP',
      genre: 'Comedy',
      status: 'Published',
      views: '975K',
      thumbnail: AppImages.movi1_image,
    ),
    ContentItem(
      title: 'Sensation',
      subtitle: 'Age Gap',
      type: 'Series',
      category: 'Popular',
      genre: 'Mystery',
      status: 'Draft',
      views: '975K',
      thumbnail: AppImages.movi2_image,
    ),
    ContentItem(
      title: 'Alone',
      subtitle: 'Age Gap',
      type: 'Movie',
      category: 'New',
      genre: 'Horror',
      status: 'Published',
      views: '975K',
      thumbnail: AppImages.movi3_image,
    ),
    ContentItem(
      title: 'Top Picks',
      subtitle: 'Age Gap',
      type: 'Series',
      category: 'Top Picks',
      genre: 'Action',
      status: 'Draft',
      views: '975K',
      thumbnail: AppImages.movi4_image,
    ),
    ContentItem(
      title: 'Dark City',
      subtitle: 'Age Gap',
      type: 'Movie',
      category: 'VIP',
      genre: 'Comedy',
      status: 'Published',
      views: '975K',
      thumbnail: AppImages.movi5_image,
    ),
  ].obs;

  void setMenu(int i) {
    selectedIndex.value = i;
  }

  Future<void> openCalendar(BuildContext context) async {
    final now = DateTime.now();
    final initial =
        selectedDate.value ?? DateTime(now.year, now.month, now.day);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(now.year - 5),
      lastDate: DateTime(now.year + 1, 12, 31),
    );
    if (picked != null) {
      selectedDate.value = picked;
      dateLabel.value = '${picked.year}/${picked.month}/${picked.day}';
    }
  }

  void setWatchlistDay(String day) {
    watchlistDayLabel.value = day;
  }
}
