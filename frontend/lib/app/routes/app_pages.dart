import 'package:get/get.dart';

import '../modules/ai_chat/ai_chat_binding.dart';
import '../modules/ai_chat/ai_chat_page.dart';
import '../modules/auth/login_binding.dart';
import '../modules/auth/login_page.dart';
import '../modules/auth/register_binding.dart';
import '../modules/auth/register_page.dart';
import '../modules/home/home_binding.dart';
import '../modules/home/home_page.dart';
import '../modules/onboarding/onboarding_binding.dart';
import '../modules/onboarding/onboarding_page.dart';
import '../modules/posts/create_post_binding.dart';
import '../modules/posts/create_post_page.dart';
import '../modules/posts/post_detail_binding.dart';
import '../modules/posts/post_detail_page.dart';
import '../modules/posts/post_list_binding.dart';
import '../modules/posts/post_list_page.dart';
import '../modules/profile/profile_binding.dart';
import '../modules/profile/profile_page.dart';
import '../modules/settings/settings_binding.dart';
import '../modules/settings/settings_page.dart';
import '../modules/splash/splash_binding.dart';
import '../modules/splash/splash_page.dart';
import '../modules/topics/topics_binding.dart';
import '../modules/topics/topics_page.dart';
import '../modules/wallet/wallet_binding.dart';
import '../modules/wallet/wallet_page.dart';
import '../routes/app_routes.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.SPLASH,
      page: () => const SplashPage(),
      binding: SplashBinding(),
    ),
    GetPage(
      name: AppRoutes.ONBOARDING,
      page: () => const OnboardingPage(),
      binding: OnboardingBinding(),
    ),
    GetPage(
      name: AppRoutes.LOGIN,
      page: () => const LoginPage(),
      binding: LoginBinding(),
    ),
    GetPage(
      name: AppRoutes.REGISTER,
      page: () => const RegisterPage(),
      binding: RegisterBinding(),
    ),
    GetPage(
      name: AppRoutes.HOME,
      page: () => const HomePage(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: AppRoutes.TOPICS,
      page: () => const TopicsPage(),
      binding: TopicsBinding(),
    ),
    GetPage(
      name: AppRoutes.POST_LIST,
      page: () => const PostListPage(),
      binding: PostListBinding(),
    ),
    GetPage(
      name: AppRoutes.POST_DETAIL,
      page: () => const PostDetailPage(),
      binding: PostDetailBinding(),
    ),
    GetPage(
      name: AppRoutes.CREATE_POST,
      page: () => const CreatePostPage(),
      binding: CreatePostBinding(),
    ),
    GetPage(
      name: AppRoutes.AI_CHAT,
      page: () => const AIChatPage(),
      binding: AIChatBinding(),
    ),
    GetPage(
      name: AppRoutes.WALLET,
      page: () => const WalletPage(),
      binding: WalletBinding(),
    ),
    GetPage(
      name: AppRoutes.PROFILE,
      page: () => const ProfilePage(),
      binding: ProfileBinding(),
    ),
    GetPage(
      name: AppRoutes.SETTINGS,
      page: () => const SettingsPage(),
      binding: SettingsBinding(),
    ),
  ];
}
