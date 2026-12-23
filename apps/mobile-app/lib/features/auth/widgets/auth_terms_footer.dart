import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/theme/nq_colors.dart';

/// Legal terms footer (`Auth/TermsFooter`, Figma `89:304`).
class AuthTermsFooter extends StatefulWidget {
  const AuthTermsFooter({super.key});

  @override
  State<AuthTermsFooter> createState() => _AuthTermsFooterState();
}

class _AuthTermsFooterState extends State<AuthTermsFooter> {
  late final TapGestureRecognizer _tapRecognizer;

  @override
  void initState() {
    super.initState();
    _tapRecognizer = TapGestureRecognizer()..onTap = _openTermsSheet;
  }

  @override
  void dispose() {
    _tapRecognizer.dispose();
    super.dispose();
  }

  void _openTermsSheet() {
    final colors = NqThemeColors.of(context);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: <Widget>[
                  Center(
                    child: Container(
                      width: 36,
                      height: 4,
                      decoration: BoxDecoration(
                        color: colors.borderStrong,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'الشروط والخصوصية',
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      height: 28 / 19,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'يستخدم تطبيق نقلة رقم هاتفك لتأكيد حسابك ومتابعة رحلاتك وحجوزات الميكروباص بأمان في الإسكندرية. لا نشارك بياناتك مع أي طرف ثالث.',
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                      height: 22 / 14,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    height: 48,
                    child: FilledButton(
                      onPressed: () => Navigator.of(sheetContext).pop(),
                      style: FilledButton.styleFrom(
                        backgroundColor: colors.brandStrong,
                        foregroundColor: colors.onBrand,
                        shape: const StadiumBorder(),
                      ),
                      child: const Text(
                        'فهمت',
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
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = NqThemeColors.of(context);

    return Text.rich(
      TextSpan(
        style: TextStyle(
          color: colors.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.w400,
          height: 18 / 12,
          letterSpacing: 0,
        ),
        children: <InlineSpan>[
          const TextSpan(text: 'عند المتابعة، فأنت توافق على سياسة '),
          TextSpan(
            text: 'الشروط والخصوصية',
            recognizer: _tapRecognizer,
            style: TextStyle(
              color: colors.textPrimary,
              fontWeight: FontWeight.w600,
              decoration: TextDecoration.underline,
              decorationColor: colors.textPrimary,
            ),
          ),
        ],
      ),
      textAlign: TextAlign.center,
    );
  }
}
