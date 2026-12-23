import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/nq_colors.dart';
import 'auth_assets.dart';

/// Full-width pill primary button (`Auth/ButtonPrimary`, height 54, radius 999).
///
/// In RTL, places the Arabic label on the right and `Icon/ArrowLeft` (`←`) on
/// the left, matching Figma node `89:246`.
class AuthButtonPrimary extends StatelessWidget {
  const AuthButtonPrimary({
    super.key,
    required this.label,
    required this.onPressed,
    this.showArrow = true,
    this.isLoading = false,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool showArrow;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colors = NqThemeColors.of(context);

    return SizedBox(
      width: double.infinity,
      height: 54,
      child: FilledButton(
        onPressed: isLoading ? null : onPressed,
        style: ButtonStyle(
          backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
            if (states.contains(WidgetState.disabled)) {
              return colors.brandStrong.withValues(alpha: 0.45);
            }
            if (states.contains(WidgetState.pressed)) {
              return colors.brandPressed;
            }
            return colors.brandStrong;
          }),
          foregroundColor: WidgetStatePropertyAll<Color>(colors.onBrand),
          elevation: const WidgetStatePropertyAll<double>(0),
          padding: const WidgetStatePropertyAll<EdgeInsets>(
            EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          ),
          shape: const WidgetStatePropertyAll<RoundedRectangleBorder>(
            RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(999)),
            ),
          ),
        ),
        child: isLoading
            ? SizedBox.square(
                dimension: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.2,
                  color: colors.onBrand,
                ),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    label,
                    style: TextStyle(
                      color: colors.onBrand,
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      height: 24 / 17,
                      letterSpacing: 0,
                    ),
                  ),
                  if (showArrow) ...<Widget>[
                    const SizedBox(width: 10),
                    SvgPicture.asset(
                      AuthAssets.iconArrowLeft,
                      width: 20,
                      height: 20,
                      colorFilter: ColorFilter.mode(
                        colors.onBrand,
                        BlendMode.srcIn,
                      ),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}

/// Outlined pill Google button (`Auth/ButtonGoogle`, height 54, radius 999).
class AuthButtonGoogle extends StatelessWidget {
  const AuthButtonGoogle({
    super.key,
    required this.onPressed,
  });

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = NqThemeColors.of(context);

    return Semantics(
      button: true,
      label: 'المتابعة باستخدام جوجل',
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            backgroundColor: colors.surface,
            side: BorderSide(color: colors.borderStrong, width: 1),
            padding: const EdgeInsets.symmetric(horizontal: 24),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(999)),
            ),
          ),
          child: SvgPicture.asset(
            AuthAssets.googleG,
            width: 22,
            height: 22,
          ),
        ),
      ),
    );
  }
}
