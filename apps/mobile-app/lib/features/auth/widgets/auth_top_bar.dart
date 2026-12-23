import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/nq_colors.dart';
import 'auth_assets.dart';

/// Outlined pill action used in the top-left of Sign In / Sign Up (`Auth/TopBarPill`).
class AuthTopBarPill extends StatelessWidget {
  const AuthTopBarPill({
    super.key,
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = NqThemeColors.of(context);

    return Material(
      color: colors.surface,
      shape: StadiumBorder(
        side: BorderSide(color: colors.borderStrong, width: 1),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: Container(
          height: 38,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            label,
            style: TextStyle(
              color: colors.textPrimary,
              fontSize: 14,
              fontWeight: FontWeight.w600,
              height: 20 / 14,
              letterSpacing: 0,
            ),
          ),
        ),
      ),
    );
  }
}

/// Top navigation bar for Auth screens (height 44):
/// RTL leading (top-right) Back Arrow (`Icon/ArrowRight`) and optional
/// trailing (top-left) widget such as [AuthTopBarPill] or Help icon.
class AuthTopBar extends StatelessWidget {
  const AuthTopBar({
    super.key,
    required this.onBack,
    this.trailing,
  });

  final VoidCallback onBack;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = NqThemeColors.of(context);

    return SizedBox(
      height: 44,
      width: double.infinity,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Semantics(
            button: true,
            label: 'رجوع',
            child: InkResponse(
              onTap: onBack,
              radius: 24,
              child: SizedBox(
                width: 36,
                height: 44,
                child: Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: SvgPicture.asset(
                    AuthAssets.iconArrowRight,
                    width: 24,
                    height: 24,
                    colorFilter: ColorFilter.mode(
                      colors.iconPrimary,
                      BlendMode.srcIn,
                    ),
                  ),
                ),
              ),
            ),
          ),
          trailing ?? const SizedBox(width: 24),
        ],
      ),
    );
  }
}
