import 'package:get/get.dart';
import 'app_routes.dart';
import '../../views/auth/login_view.dart';
import '../../views/auth/signup_view.dart';
import '../../views/home/home_view.dart';
import '../../views/detail/detail_view.dart';
import '../../views/favorites/favorites_view.dart';
import '../../views/settings/settings_menu_view.dart';
import '../../views/settings/settings_screen_view.dart';
import '../../views/notifications/notification_settings_view.dart';

class AppPages {
  static const INITIAL = AppRoutes.LOGIN;

  static final routes = [
    GetPage(name: AppRoutes.LOGIN, page: () => const LoginView()),
    GetPage(name: AppRoutes.SIGNUP, page: () => const SignupView()),
    GetPage(name: AppRoutes.HOME, page: () => const HomeView()),
    GetPage(
      name: AppRoutes.DETAIL,
      page: () => const DetailView(),
    ),
    GetPage(name: AppRoutes.FAVORITES, page: () => const FavoritesView()),
    GetPage(name: AppRoutes.SETTINGS_MENU, page: () => const SettingsMenuView()),
    GetPage(name: AppRoutes.SETTINGS_SCREEN, page: () => const SettingsScreenView()),
    GetPage(name: AppRoutes.NOTIFICATIONS, page: () => const NotificationSettingsView()),
  ];
}
