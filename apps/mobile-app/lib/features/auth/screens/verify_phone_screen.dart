import 'dart:async';

import 'package:flutter/services.dart';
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
import '../widgets/auth_terms_footer.dart';
import '../widgets/auth_top_bar.dart';

/// `05 — Verify Phone · التحقق من رقمك` (Figma `91:440` Light / `91:602` Dark).
class VerifyPhoneScreen extends StatefulWidget {
  const VerifyPhoneScreen({super.key});

  @override
  State<VerifyPhoneScreen> createState() => _VerifyPhoneScreenState();
}

class _VerifyPhoneScreenState extends State<VerifyPhoneScreen>
    with SingleTickerProviderStateMixin {
  static const int _otpLength = 4;
  static const int _initialSeconds = 45;

  final TextEditingController _otpController = TextEditingController();
  final FocusNode _otpFocus = FocusNode();

  late final AnimationController _caretController;
  Timer? _resendTimer;
  int _secondsRemaining = _initialSeconds;
  String? _errorText;

  @override
  void initState() {
    super.initState();
    _caretController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 600),
    );

    _otpFocus.addListener(_onFocusChange);
    _startResendCountdown();
  }

  void _syncCaretAnimation() {
    final shouldBlink =
        _otpFocus.hasFocus && _otpController.text.length < _otpLength;
    if (shouldBlink) {
      if (!_caretController.isAnimating) {
        _caretController.repeat(reverse: true);
      }
    } else if (_caretController.isAnimating) {
      _caretController
        ..stop()
        ..value = 1.0;
    }
  }

  void _onFocusChange() {
    _syncCaretAnimation();
    if (mounted) setState(() {});
  }

  void _startResendCountdown() {
    _resendTimer?.cancel();
    setState(() => _secondsRemaining = _initialSeconds);
    _resendTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_secondsRemaining <= 1) {
        timer.cancel();
        setState(() => _secondsRemaining = 0);
      } else {
        setState(() => _secondsRemaining--);
      }
    });
  }

  @override
  void dispose() {
    _resendTimer?.cancel();
    _caretController.dispose();
    _otpFocus.removeListener(_onFocusChange);
    _otpFocus.dispose();
    _otpController.dispose();
    super.dispose();
  }

  void _handleBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.welcome);
    }
  }

  void _handleResend() {
    if (_secondsRemaining > 0) return;
    _startResendCountdown();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          'تم إرسال رمز تحقق جديد إلى هاتفك',
          textDirection: TextDirection.rtl,
          style: TextStyle(letterSpacing: 0),
        ),
      ),
    );
  }

  void _showHelpSheet() {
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
                    'لم يصلك رمز التحقق؟',
                    style: TextStyle(
                      color: colors.textPrimary,
                      fontSize: 19,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'تأكد من قوة شبكة الموبايل ومن صحة الرقم المدخل. يمكنك طلب إعادة إرسال الرمز بعد انتهاء العداد أو تعديل رقم الهاتف بالرجوع للخطوة السابقة.',
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 14,
                      height: 22 / 14,
                      letterSpacing: 0,
                    ),
                  ),
                  const SizedBox(height: 20),
                  AuthButtonPrimary(
                    label: 'حسناً',
                    showArrow: false,
                    onPressed: () => Navigator.of(sheetContext).pop(),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _submit() {
    final code = _otpController.text.replaceAll(RegExp(r'\D'), '');
    if (code.length < _otpLength) {
      setState(() => _errorText = 'أدخل رمز التحقق المكوّن من 4 أرقام');
      _otpFocus.requestFocus();
      return;
    }

    FocusScope.of(context).unfocus();
    final origin = context.read<AuthFlowController>().verificationOrigin;
    if (origin == VerificationOrigin.forgotPassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'تم التحقق من رقمك، يمكنك الآن تسجيل الدخول بكلمة السر الجديدة',
            textDirection: TextDirection.rtl,
            style: TextStyle(letterSpacing: 0),
          ),
        ),
      );
      context.go(AppRoutes.signIn);
      return;
    }

    context.go(AppRoutes.accountReady);
  }

  String _formatCountdown(int totalSeconds) {
    final mins = (totalSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (totalSeconds % 60).toString().padLeft(2, '0');
    return '$mins:$secs';
  }

  @override
  Widget build(BuildContext context) {
    final colors = NqThemeColors.of(context);
    final phoneDisplay =
        context.watch<AuthFlowController>().formattedInternationalPhone;
    final code = _otpController.text;
    final hasError = _errorText != null && _errorText!.isNotEmpty;

    return AuthScreenScaffold(
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AuthTopBar(
            onBack: _handleBack,
            trailing: Semantics(
              button: true,
              label: 'مساعدة',
              child: InkResponse(
                onTap: _showHelpSheet,
                radius: 24,
                child: SizedBox(
                  width: 36,
                  height: 44,
                  child: Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: SvgPicture.asset(
                      AuthAssets.iconHelp,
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
          ),
          const SizedBox(height: 24),
          Text(
            'التحقق من رقمك',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: colors.textPrimary,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 38 / 26,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'لقد أرسلنا رمزاً عبر الرسائل القصيرة إلى',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: colors.textSecondary,
              fontSize: 15,
              fontWeight: FontWeight.w400,
              height: 24 / 15,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 8),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: Directionality(
              textDirection: TextDirection.ltr,
              child: Text(
                phoneDisplay,
                style: TextStyle(
                  color: colors.textPrimary,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  height: 24 / 15,
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),

          // 4-digit OTP input cells (LTR order matching Figma 91:468)
          Stack(
            alignment: Alignment.center,
            children: <Widget>[
              // Backing numeric TextField for native keyboard, paste & SMS autofill.
              SizedBox(
                height: 60,
                child: Opacity(
                  opacity: 0.0,
                  child: TextField(
                    controller: _otpController,
                    focusNode: _otpFocus,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    autofillHints: const <String>[AutofillHints.oneTimeCode],
                    maxLength: _otpLength,
                    showCursor: false,
                    enableInteractiveSelection: false,
                    inputFormatters: <TextInputFormatter>[
                      FilteringTextInputFormatter.digitsOnly,
                      LengthLimitingTextInputFormatter(_otpLength),
                    ],
                    decoration: const InputDecoration(
                      counterText: '',
                      border: InputBorder.none,
                    ),
                    onChanged: (_) {
                      _syncCaretAnimation();
                      setState(() => _errorText = null);
                    },
                    onSubmitted: (_) => _submit(),
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => _otpFocus.requestFocus(),
                behavior: HitTestBehavior.opaque,
                child: Directionality(
                  textDirection: TextDirection.ltr,
                  child: Row(
                    children: List<Widget>.generate(_otpLength, (index) {
                      final hasDigit = index < code.length;
                      final isActive =
                          index == code.length.clamp(0, _otpLength - 1) &&
                              code.length < _otpLength;
                      final showCaret = isActive && _otpFocus.hasFocus;

                      final Color cellBg;
                      final Color cellBorder;
                      final double borderWidth;

                      if (hasError) {
                        cellBg = colors.errorSoft;
                        cellBorder = colors.error;
                        borderWidth = 1.5;
                      } else if (isActive) {
                        cellBg = colors.surface;
                        cellBorder = colors.textPrimary;
                        borderWidth = 1.5;
                      } else if (hasDigit) {
                        cellBg = colors.surface;
                        cellBorder = colors.borderStrong;
                        borderWidth = 1.0;
                      } else {
                        cellBg = colors.surfaceRaised;
                        cellBorder = colors.borderStrong;
                        borderWidth = 1.0;
                      }

                      return Expanded(
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 140),
                          height: 60,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: cellBg,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: cellBorder,
                              width: borderWidth,
                            ),
                          ),
                          child: hasDigit
                              ? Text(
                                  code[index],
                                  style: TextStyle(
                                    color: colors.textPrimary,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    height: 28 / 22,
                                  ),
                                )
                              : showCaret
                                  ? FadeTransition(
                                      opacity: _caretController,
                                      child: Container(
                                        width: 1.5,
                                        height: 22,
                                        decoration: BoxDecoration(
                                          color: colors.textPrimary,
                                          borderRadius:
                                              BorderRadius.circular(1),
                                        ),
                                      ),
                                    )
                                  : null,
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ],
          ),
          if (hasError) ...<Widget>[
            const SizedBox(height: 8),
            Text(
              _errorText!,
              textAlign: TextAlign.right,
              style: TextStyle(
                color: colors.error,
                fontSize: 12,
                fontWeight: FontWeight.w400,
                height: 18 / 12,
                letterSpacing: 0,
              ),
            ),
          ],
          const SizedBox(height: 24),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: _secondsRemaining > 0
                ? Text(
                    'لم يصلك الرمز؟ إعادة الإرسال بعد ${_formatCountdown(_secondsRemaining)}',
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: colors.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                      height: 20 / 13,
                      letterSpacing: 0,
                    ),
                  )
                : InkWell(
                    onTap: _handleResend,
                    borderRadius: BorderRadius.circular(8),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2),
                      child: Text(
                        'لم يصلك الرمز؟ إعادة الإرسال الآن',
                        style: TextStyle(
                          color: colors.textPrimary,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          height: 20 / 13,
                          letterSpacing: 0,
                          decoration: TextDecoration.underline,
                          decorationColor: colors.textPrimary,
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
      bottomAction: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          AuthButtonPrimary(
            label: 'تأكيد',
            onPressed: _submit,
          ),
          const SizedBox(height: 14),
          const AuthTermsFooter(),
        ],
      ),
    );
  }
}
