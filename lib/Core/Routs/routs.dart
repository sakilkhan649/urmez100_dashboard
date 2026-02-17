import 'package:get/get.dart';
import '../../Views/Auth/Login/login_screen.dart';
import '../../Views/DashBoard/Admin_Dashboard/admin_dashboard.dart';

class Routes {
  static const String loginScreen = "/LoginScreen";
  static const String adminDashboard = "/AdminDashboard";
  static List<GetPage> routes = [
    GetPage(
      name: loginScreen,
      page: () => LoginScreen(),
      transition: Transition.noTransition,
    ),
    GetPage(
      name: adminDashboard,
      page: () => AdminDashboard(),
      transition: Transition.noTransition,
    )
  ];
}