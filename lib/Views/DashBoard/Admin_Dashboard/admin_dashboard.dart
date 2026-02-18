import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../Utils/colors.dart';
import '../../../Widgets/app_text.dart';
import '../../../Widgets/sidebar.dart';
import '../../../Widgets/stat_card.dart';
import '../../../Widgets/circle_chart.dart';
import '../../../Widgets/content_row.dart';
import '../../../Controllers/DashBoard/admin_dashboard_controller.dart';
import '../../../Widgets/top_bar.dart';
import '../../../Widgets/streaming_performance_chart.dart';

class AdminDashboard extends StatelessWidget {
  AdminDashboard({super.key});
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final c = Get.put(AdminDashboardController());
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 900;

        final bodyContent = Column(
          children: [
            Container(
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade200, width: 1),
              ),
              child: TopBar(
                title: 'Admin Dashboard',
                onMenuTap: isDesktop
                    ? null
                    : () {
                        _scaffoldKey.currentState?.openDrawer();
                      },
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 24.w,
                    vertical: 24.h,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final count = constraints.maxWidth > 1200
                              ? 4
                              : constraints.maxWidth > 900
                              ? 3
                              : 2;
                          return Obx(() {
                            final stats = c.stats;
                            return GridView.builder(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: count,
                                    mainAxisSpacing: 16,
                                    crossAxisSpacing: 16,
                                    childAspectRatio: 2.8,
                                  ),
                              itemCount: stats.length,
                              itemBuilder: (_, i) {
                                final s = stats[i];
                                return StatCard(
                                  icon: s.icon,
                                  svgAsset: s.svgAsset,
                                  color: s.color,
                                  title: s.title,
                                  value: s.value,
                                  delta: s.delta,
                                );
                              },
                            );
                          });
                        },
                      ),
                      SizedBox(height: 16.h),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          if (constraints.maxWidth < 1100) {
                            return Column(
                              children: [
                                Container(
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: AppText(
                                              'Streaming Performance',
                                              fontSize: 14.sp,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Material(
                                            color: Colors.transparent,
                                            child: InkWell(
                                              onTap: () =>
                                                  c.openCalendar(context),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      vertical: 6,
                                                      horizontal: 10,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: Colors.grey.shade200,
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                ),
                                                child: Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    const Icon(
                                                      Icons
                                                          .calendar_today_outlined,
                                                      size: 14,
                                                      color: Colors.black54,
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Obx(
                                                      () => AppText(
                                                        c.dateLabel.value,
                                                        fontSize: 12,
                                                        color: Colors.black54,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 12),
                                      const Expanded(
                                        child: StreamingPerformanceChart(),
                                      ),
                                    ],
                                  ),
                                ),
                                SizedBox(height: 16.h),
                                Obx(() {
                                  final data = Map<String, double>.from(
                                    c.watchlist,
                                  );
                                  return CircleChart(
                                    data: data,
                                    colors: const [
                                      Colors.teal,
                                      Colors.green,
                                      Colors.blue,
                                    ],
                                    filterLabel: c.watchlistDayLabel.value,
                                    onFilterChange: c.setWatchlistDay,
                                  );
                                }),
                              ],
                            );
                          } else {
                            return Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: Container(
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
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                              child: AppText(
                                                'Streaming Performance',
                                                fontSize: 14.sp,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            Material(
                                              color: Colors.transparent,
                                              child: InkWell(
                                                onTap: () =>
                                                    c.openCalendar(context),
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        vertical: 6,
                                                        horizontal: 10,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    color: Colors.grey.shade200,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                  ),
                                                  child: Row(
                                                    mainAxisSize:
                                                        MainAxisSize.min,
                                                    children: [
                                                      const Icon(
                                                        Icons
                                                            .calendar_today_outlined,
                                                        size: 14,
                                                        color: Colors.black54,
                                                      ),
                                                      const SizedBox(width: 6),
                                                      Obx(
                                                        () => AppText(
                                                          c.dateLabel.value,
                                                          fontSize: 12,
                                                          color: Colors.black54,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                        const SizedBox(height: 12),
                                        const Expanded(
                                          child: StreamingPerformanceChart(),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16.w),
                                Expanded(
                                  flex: 1,
                                  child: Obx(() {
                                    final data = Map<String, double>.from(
                                      c.watchlist,
                                    );
                                    return CircleChart(
                                      data: data,
                                      colors: const [
                                        Colors.teal,
                                        Colors.green,
                                        Colors.blue,
                                      ],
                                      filterLabel: c.watchlistDayLabel.value,
                                      onFilterChange: c.setWatchlistDay,
                                    );
                                  }),
                                ),
                              ],
                            );
                          }
                        },
                      ),
                      SizedBox(height: 16.h),
                      Container(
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
                                    'Content Management',
                                    fontSize: 14.sp,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {},
                                  style: TextButton.styleFrom(
                                    backgroundColor: const Color(0xFF4C59D5),
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                      horizontal: 14,
                                    ),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                  child: const Text('View All'),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            LayoutBuilder(
                              builder: (context, constraints) {
                                final tableWidth = constraints.maxWidth < 900
                                    ? 900.0
                                    : constraints.maxWidth;
                                return SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: SizedBox(
                                    width: tableWidth,
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                            vertical: 12,
                                            horizontal: 12,
                                          ),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFE0F2F1),
                                            borderRadius: BorderRadius.circular(
                                              8,
                                            ),
                                          ),
                                          child: Row(
                                            children: const [
                                              SizedBox(
                                                width: 56,
                                                child: Align(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  child: Text('Thumbnail'),
                                                ),
                                              ),
                                              SizedBox(width: 12),
                                              Expanded(
                                                flex: 2,
                                                child: Text('Title'),
                                              ),
                                              Expanded(child: Text('Type')),
                                              Expanded(child: Text('Category')),
                                              Expanded(child: Text('Genre')),
                                              Expanded(child: Text('Status')),
                                              SizedBox(
                                                width: 70,
                                                child: Align(
                                                  alignment:
                                                      Alignment.centerRight,
                                                  child: Text('Views'),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        const SizedBox(height: 6),
                                        Obx(
                                          () => Column(
                                            children: c.contents
                                                .map(
                                                  (e) => Padding(
                                                    padding:
                                                        const EdgeInsets.symmetric(
                                                          vertical: 6,
                                                        ),
                                                    child: Column(
                                                      children: [
                                                        ContentRow(
                                                          thumbnail:
                                                              e.thumbnail,
                                                          title: e.title,
                                                          subtitle: e.subtitle,
                                                          type: e.type,
                                                          category: e.category,
                                                          genre: e.genre,
                                                          status: e.status,
                                                          views: e.views,
                                                        ),
                                                        const Padding(
                                                          padding:
                                                              EdgeInsets.only(
                                                                top: 12,
                                                              ),
                                                          child: Divider(
                                                            height: 1,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                )
                                                .toList(),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        );

        return Scaffold(
          key: _scaffoldKey,
          drawer: isDesktop ? null : Drawer(child: Sidebar()),
          body: Row(
            children: [
              if (isDesktop) Sidebar(),
              Expanded(child: bodyContent),
            ],
          ),
          backgroundColor: AppColors.white100,
        );
      },
    );
  }
}
