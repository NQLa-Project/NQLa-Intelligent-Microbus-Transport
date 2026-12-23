import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../features/auth/screens/account_ready_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/sign_in_screen.dart';
import '../../features/auth/screens/sign_up_screen.dart';
import '../../features/auth/screens/verify_phone_screen.dart';
import '../../features/auth/screens/welcome_screen.dart';
import '../../features/splash/screens/splash_screen.dart';

/// Named route paths for the NQLa mobile app.
abstract final class AppRoutes {
  static const String splash = '/splash';
  static const String welcome = '/welcome';
  static const String signIn = '/auth/sign-in';
  static const String signUp = '/auth/sign-up';
  static const String verifyPhone = '/auth/verify-phone';
  static const String forgotPassword = '/auth/forgot-password';
  static const String accountReady = '/auth/account-ready';
  static const String home = '/home';
}

CustomTransitionPage<void> _fadePage({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
  int durationMs = 360,
}) {
  final reducedMotion = MediaQuery.disableAnimationsOf(context);
  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: Duration(milliseconds: reducedMotion ? 150 : durationMs),
    reverseTransitionDuration: const Duration(milliseconds: 220),
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final fade = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(opacity: fade, child: child);
    },
  );
}

/// RTL forward navigation transition per DESIGN.md: forward pushes slide in
/// gently from the left (`-0.08 -> 0`) matching the RTL `←` arrow direction.
CustomTransitionPage<void> _rtlSlidePage({
  required BuildContext context,
  required GoRouterState state,
  required Widget child,
}) {
  final reducedMotion = MediaQuery.disableAnimationsOf(context);
  return CustomTransitionPage<void>(
    key: state.pageKey,
    transitionDuration: Duration(milliseconds: reducedMotion ? 150 : 240),
    reverseTransitionDuration: Duration(milliseconds: reducedMotion ? 150 : 220),
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      if (reducedMotion) {
        return FadeTransition(opacity: curved, child: child);
      }
      final slide = Tween<Offset>(
        begin: const Offset(-0.08, 0),
        end: Offset.zero,
      ).animate(curved);
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(position: slide, child: child),
      );
    },
  );
}

/// Builds the app's [GoRouter] starting at [AppRoutes.splash] and flowing
/// through the Onboarding & Auth screens into [homeBuilder].
GoRouter createAppRouter({
  required WidgetBuilder homeBuilder,
  String initialLocation = AppRoutes.splash,
  Future<void> Function()? onInitialize,
  Duration splashDuration = const Duration(milliseconds: 1750),
}) {
  return GoRouter(
    initialLocation: initialLocation,
    routes: <RouteBase>[
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) => NoTransitionPage<void>(
          key: state.pageKey,
          child: SplashScreen(
            introDuration: splashDuration,
            onInitialize: onInitialize,
            onComplete: () => context.go(AppRoutes.welcome),
          ),
        ),
      ),
      GoRoute(
        path: AppRoutes.welcome,
        pageBuilder: (context, state) => _fadePage(
          context: context,
          state: state,
          child: const WelcomeScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.signIn,
        pageBuilder: (context, state) => _rtlSlidePage(
          context: context,
          state: state,
          child: const SignInScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.signUp,
        pageBuilder: (context, state) => _rtlSlidePage(
          context: context,
          state: state,
          child: const SignUpScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.verifyPhone,
        pageBuilder: (context, state) => _rtlSlidePage(
          context: context,
          state: state,
          child: const VerifyPhoneScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        pageBuilder: (context, state) => _rtlSlidePage(
          context: context,
          state: state,
          child: const ForgotPasswordScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.accountReady,
        pageBuilder: (context, state) => _fadePage(
          context: context,
          state: state,
          durationMs: 280,
          child: const AccountReadyScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.home,
        pageBuilder: (context, state) => _fadePage(
          context: context,
          state: state,
          child: homeBuilder(context),
        ),
      ),
    ],
  );
}
