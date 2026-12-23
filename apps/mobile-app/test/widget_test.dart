import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mobile_app/core/router/app_router.dart';
import 'package:mobile_app/features/splash/widgets/nqla_animated_logo.dart';
import 'package:mobile_app/main.dart';

void main() {
  testWidgets('Animated splash transitions smoothly into Welcome screen', (
    tester,
  ) async {
    await tester.pumpWidget(
      const NQLaApp(splashDuration: Duration(milliseconds: 400)),
    );

    expect(find.byType(NqlaAnimatedLogo), findsOneWidget);
    expect(find.text('نقلة'), findsOneWidget);

    await tester.pumpAndSettle();
    expect(find.text('أهلاً بكم في نقلة'), findsOneWidget);
    expect(find.text('المتابعة برقم الهاتف'), findsOneWidget);
    expect(find.text('العربية (مصر)'), findsOneWidget);
  });

  testWidgets('Splash waits for async initialization before navigating', (
    tester,
  ) async {
    final initCompleter = Completer<void>();

    await tester.pumpWidget(
      NQLaApp(
        splashDuration: const Duration(milliseconds: 250),
        onInitialize: () => initCompleter.future,
      ),
    );

    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(NqlaAnimatedLogo), findsOneWidget);
    expect(find.text('أهلاً بكم في نقلة'), findsNothing);

    initCompleter.complete();
    await tester.pumpAndSettle();
    expect(find.text('أهلاً بكم في نقلة'), findsOneWidget);
  });

  testWidgets('Splash respects reduced-motion accessibility setting', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: NQLaApp(splashDuration: Duration(milliseconds: 1750)),
      ),
    );

    expect(find.byType(NqlaAnimatedLogo), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pumpAndSettle();
    expect(find.text('أهلاً بكم في نقلة'), findsOneWidget);
  });

  testWidgets('Full Sign Up -> Verify Phone -> Account Ready -> Home flow', (
    tester,
  ) async {
    await tester.pumpWidget(const NQLaApp(initialLocation: AppRoutes.signUp));
    await tester.pumpAndSettle();

    expect(find.text('اشتراك'), findsOneWidget);
    expect(find.text('راكب'), findsOneWidget);
    expect(find.text('سواق'), findsOneWidget);

    // Toggle role to Driver (سواق)
    await tester.tap(find.text('سواق'));
    await tester.pumpAndSettle();

    // Fill name, phone, and password
    final textFields = find.byType(TextField);
    expect(textFields, findsNWidgets(3));
    await tester.enterText(textFields.at(0), 'كريم حسن');
    await tester.enterText(textFields.at(1), '1001234567');
    await tester.enterText(textFields.at(2), 'secret123');
    await tester.pump();

    await tester.tap(find.text('المتابعة برقم الهاتف'));
    await tester.pumpAndSettle();

    // Verify Phone screen displays formatted +20 number and 4-digit OTP flow
    expect(find.text('التحقق من رقمك'), findsOneWidget);
    expect(find.text('+20 100 123 4567'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '4821');
    await tester.pump();

    await tester.tap(find.text('تأكيد'));
    await tester.pumpAndSettle();

    // Account Ready shows dynamic user details
    expect(find.text('حسابك جاهز'), findsOneWidget);
    expect(find.textContaining('كريم'), findsOneWidget);
    expect(find.text('سواق'), findsOneWidget);
    expect(find.text('010 0123 4567'), findsOneWidget);

    await tester.tap(find.text('ابدأ الآن'));
    await tester.pumpAndSettle();

    expect(find.text('أهلاً بيك يا كريم في نقلة'), findsOneWidget);
  });

  testWidgets('Sign In navigates to Forgot Password and verifies phone', (
    tester,
  ) async {
    await tester.pumpWidget(const NQLaApp(initialLocation: AppRoutes.welcome));
    await tester.pumpAndSettle();

    await tester.tap(find.text('المتابعة برقم الهاتف'));
    await tester.pumpAndSettle();
    expect(find.text('تسجيل الدخول'), findsOneWidget);

    await tester.tap(find.text('نسيت كلمة السر؟'));
    await tester.pumpAndSettle();
    expect(find.text('هل نسيت كلمة السر'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '1223456789');
    await tester.tap(find.text('متابعة'));
    await tester.pumpAndSettle();

    expect(find.text('التحقق من رقمك'), findsOneWidget);
    expect(find.text('+20 122 345 6789'), findsOneWidget);
  });
}
