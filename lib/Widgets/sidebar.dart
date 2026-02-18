import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../Utils/colors.dart';
import '../Utils/images.dart';
import '../Controllers/DashBoard/admin_dashboard_controller.dart';
import 'app_text.dart';
import 'svg_icon.dart';

class Sidebar extends StatelessWidget {
  final List<_Item> _items = const [
    _Item('assets/icons/dashboard_icon.svg', 'Dashboard'),
    _Item('assets/icons/contant_man_icon.svg', 'Content Management'),
    _Item('assets/icons/categories_icon.svg', 'Categories'),
    _Item('assets/icons/users_icon.svg', 'Users'),
    _Item('assets/icons/subscbrie_icon.svg', 'Subscribes'),
    _Item('assets/icons/revenues_icon.svg', 'Revenues'),
    _Item('assets/icons/terms_conditions_icon.svg', 'Terms & Conditions'),
    _Item('assets/icons/privacy_policy_icon.svg', 'Privacy Policy'),
    _Item('assets/icons/settings_icon.svg', 'Settings'),
  ];
  Sidebar({super.key});
  @override
  Widget build(BuildContext context) {
    final c = Get.find<AdminDashboardController>();
    return Container(
      width: 250,
      decoration: BoxDecoration(color: Colors.white),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Row(
              children: [
                const SizedBox(width: 16),
                Image.asset(AppImages.app_logo, height: 40),
                const SizedBox(width: 12),
                AppText('Streaming', fontSize: 16, fontWeight: FontWeight.w700),
              ],
            ),
          ),
          Expanded(
            child: Obx(() {
              final current = c.selectedIndex.value;
              return ListView.separated(
                itemCount: _items.length + 1,
                separatorBuilder: (_, __) => const SizedBox(height: 6),
                itemBuilder: (context, index) {
                  if (index == _items.length) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 24,
                      ),
                      child: _logout(),
                    );
                  }
                  final item = _items[index];
                  final selected = current == index;
                  return InkWell(
                    onTap: () => c.setMenu(index),
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 4,
                      ),
                      padding: const EdgeInsets.symmetric(
                        vertical: 12,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: selected
                            ? const Color(0xFFFF5722)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Row(
                        children: [
                          SvgIcon(
                            asset: item.asset,
                            color: selected ? Colors.white : Colors.black87,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: AppText(
                              item.label,
                              fontSize: 14,
                              color: selected ? Colors.white : Colors.black87,
                              fontWeight: selected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _logout() {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          SvgIcon(
            asset: 'assets/icons/logout_icon.svg',
            color: AppColors.red100,
          ),
          const SizedBox(width: 10),
          AppText('Logout', fontSize: 14, color: AppColors.red100),
        ],
      ),
    );
  }
}

class _Item {
  final String asset;
  final String label;
  const _Item(this.asset, this.label);
}
