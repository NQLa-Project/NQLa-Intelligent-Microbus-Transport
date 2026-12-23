import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/nq_colors.dart';
import '../state/auth_flow_controller.dart';
import '../widgets/auth_assets.dart';
import '../widgets/auth_buttons.dart';
import '../widgets/auth_scaffold.dart';

/// `07 — Account Ready · حسابك جاهز` (Figma `91:528`).
class AccountReadyScreen extends StatefulWidget {
  const AccountReadyScreen({super.key});

  @override
  State<AccountReadyScreen> createState() => _AccountReadyScreenState();
}

class _AccountReadyScreenState extends State<AccountReadyScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final Animation<double> _emblemScale;

  @override
  void initState() {
    super.initState();
    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 420),
    );
    _emblemScale = CurvedAnimation(
      parent: _entranceController,
      curve: Curves.easeOutBack,
    );
    _entranceController.forward();
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = NqThemeColors.of(context);
    final auth = context.watch<AuthFlowController>();
    final reducedMotion = MediaQuery.disableAnimationsOf(context);

    final emblem = Container(
      width: 68,
      height: 68,
      decoration: BoxDecoration(
        color: colors.subtle,
        shape: BoxShape.circle,
        border: Border.all(color: colors.borderDefault, width: 1),
      ),
      alignment: Alignment.center,
      child: SvgPicture.asset(
        AuthAssets.iconCheck,
        width: 28,
        height: 28,
      ),
    );

    return AuthScreenScaffold(
      centerContent: true,
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          reducedMotion
              ? emblem
              : ScaleTransition(scale: _emblemScale, child: emblem),
          const SizedBox(height: 20),
          Text(
            'حسابك جاهز',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: colors.textPrimary,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 38 / 26,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 10),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 306),
            child: Text(
              'أهلاً بك يا ${auth.displayFirstName} في نقلة. يمكنك الآن استكشاف خطوط الميكروباص في إسكندرية.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.textSecondary,
                fontSize: 15,
                fontWeight: FontWeight.w400,
                height: 24 / 15,
                letterSpacing: 0,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: colors.surfaceRaised,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(color: colors.borderDefault, width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  auth.role.labelAr,
                  style: TextStyle(
                    color: colors.textPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    height: 20 / 13,
                    letterSpacing: 0,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    '·',
                    style: TextStyle(
                      color: colors.textTertiary,
                      fontSize: 13,
                      height: 20 / 13,
                    ),
                  ),
                ),
                Text(
                  'الإسكندرية',
                  style: TextStyle(
                    color: colors.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    height: 20 / 13,
                    letterSpacing: 0,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text(
                    '·',
                    style: TextStyle(
                      color: colors.textTertiary,
                      fontSize: 13,
                      height: 20 / 13,
                    ),
                  ),
                ),
                Directionality(
                  textDirection: TextDirection.ltr,
                  child: Text(
                    auth.formattedLocalPhone,
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      height: 20 / 13,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomAction: AuthButtonPrimary(
        label: 'ابدأ الآن',
        onPressed: () => context.go(AppRoutes.home),
      ),
    );
  }
}
