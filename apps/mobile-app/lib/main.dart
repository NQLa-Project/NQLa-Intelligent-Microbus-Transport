import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'core/router/app_router.dart';
import 'core/theme/nq_colors.dart';
import 'core/theme/nq_theme.dart';
import 'features/auth/state/auth_flow_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
  runApp(const NQLaApp());
}

class NQLaApp extends StatefulWidget {
  const NQLaApp({
    super.key,
    this.initialLocation = AppRoutes.splash,
    this.onInitialize,
    this.splashDuration = const Duration(milliseconds: 1750),
  });

  final String initialLocation;
  final Future<void> Function()? onInitialize;
  final Duration splashDuration;

  @override
  State<NQLaApp> createState() => _NQLaAppState();
}

class _NQLaAppState extends State<NQLaApp> {
  late final GoRouter _router;

  @override
  void initState() {
    super.initState();
    _router = createAppRouter(
      initialLocation: widget.initialLocation,
      onInitialize: widget.onInitialize,
      splashDuration: widget.splashDuration,
      homeBuilder: (_) => const _PlaceholderHomeScreen(),
    );
  }

  @override
  void dispose() {
    _router.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<AuthFlowController>(
      create: (_) => AuthFlowController(),
      child: MaterialApp.router(
        title: 'نقلة — NQLa',
        debugShowCheckedModeBanner: false,
        themeMode: ThemeMode.system,
        theme: NqTheme.light(),
        darkTheme: NqTheme.dark(),
        routerConfig: _router,
      ),
    );
  }
}

class _PlaceholderHomeScreen extends StatelessWidget {
  const _PlaceholderHomeScreen();

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final colors = NqThemeColors.of(context);
    final auth = context.watch<AuthFlowController>();

    final overlayStyle = SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: isDark ? Brightness.light : Brightness.dark,
      statusBarBrightness: isDark ? Brightness.dark : Brightness.light,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarIconBrightness:
          isDark ? Brightness.light : Brightness.dark,
    );

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: overlayStyle,
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: Scaffold(
          backgroundColor: colors.canvas,
          body: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Text(
                      'أهلاً بيك يا ${auth.displayFirstName} في نقلة',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: colors.textPrimary,
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${auth.role.labelAr} · الإسكندرية',
                      style: TextStyle(
                        color: colors.textSecondary,
                        fontSize: 15,
                        height: 1.5,
                        letterSpacing: 0,
                      ),
                    ),
                    const SizedBox(height: 28),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: FilledButton.icon(
                        onPressed: () => context.go(AppRoutes.welcome),
                        style: FilledButton.styleFrom(
                          backgroundColor: colors.brandStrong,
                          foregroundColor: colors.onBrand,
                          shape: const StadiumBorder(),
                        ),
                        icon: const Icon(Icons.login_rounded),
                        label: const Text(
                          'استعراض شاشات الدخول',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      height: 50,
                      child: OutlinedButton.icon(
                        onPressed: () => context.go(AppRoutes.splash),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: colors.textPrimary,
                          side: BorderSide(color: colors.borderStrong),
                          shape: const StadiumBorder(),
                        ),
                        icon: const Icon(Icons.replay_rounded),
                        label: const Text(
                          'إعادة عرض شاشة البداية',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
