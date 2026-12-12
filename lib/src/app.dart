import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'core/theme/pixora_theme.dart';
import 'features/auth/auth_views.dart';
import 'features/navigation/app_shell.dart';
import 'features/onboarding/onboarding_view.dart';

import 'package:get_storage/get_storage.dart';

abstract final class AppRoutes {
  static const onboarding = '/onboarding';
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const forgotPassword = '/forgot-password';
  static const home = '/home';
}

class PixoraApp extends StatelessWidget {
  const PixoraApp({super.key});

  @override
  Widget build(BuildContext context) => GetMaterialApp(
    title: 'PIXORA AI',
    debugShowCheckedModeBanner: false,
    theme: PixoraTheme.light,
    initialRoute: GetStorage().read<bool>('onboarding_complete') == true
        ? AppRoutes.home
        : AppRoutes.onboarding,
    getPages: [
      GetPage(name: AppRoutes.onboarding, page: () => const OnboardingView()),
      GetPage(name: AppRoutes.signIn, page: () => const SignInView()),
      GetPage(name: AppRoutes.signUp, page: () => const SignUpView()),
      GetPage(
        name: AppRoutes.forgotPassword,
        page: () => const ForgotPasswordView(),
      ),
      GetPage(name: AppRoutes.home, page: () => const AppShell()),
    ],
  );
}
