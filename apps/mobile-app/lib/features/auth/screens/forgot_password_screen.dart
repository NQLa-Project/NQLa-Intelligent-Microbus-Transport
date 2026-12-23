import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../../../core/router/app_router.dart';
import '../../../core/theme/nq_colors.dart';
import '../state/auth_flow_controller.dart';
import '../widgets/auth_buttons.dart';
import '../widgets/auth_inputs.dart';
import '../widgets/auth_scaffold.dart';
import '../widgets/auth_terms_footer.dart';
import '../widgets/auth_top_bar.dart';

/// `06 — Forgot Password · هل نسيت كلمة السر` (Figma `91:483`).
class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final FocusNode _phoneFocus = FocusNode();
  String? _phoneError;

  @override
  void dispose() {
    _phoneController.dispose();
    _phoneFocus.dispose();
    super.dispose();
  }

  void _handleBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.signIn);
    }
  }

  void _submit() {
    final rawPhone = _phoneController.text.trim();
    if (!AuthFlowController.isValidEgyptianMobile(rawPhone)) {
      setState(
        () => _phoneError = 'أدخل رقم موبايل مصري صحيح (10 أرقام بعد +20)',
      );
      return;
    }

    FocusScope.of(context).unfocus();
    context.read<AuthFlowController>().startForgotPassword(rawPhone: rawPhone);
    context.push(AppRoutes.verifyPhone);
  }

  @override
  Widget build(BuildContext context) {
    final colors = NqThemeColors.of(context);

    return AuthScreenScaffold(
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AuthTopBar(onBack: _handleBack),
          const SizedBox(height: 24),
          Text(
            'هل نسيت كلمة السر',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: colors.textPrimary,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 38 / 26,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 20),
          AuthPhoneInput(
            controller: _phoneController,
            focusNode: _phoneFocus,
            label: 'أدخل رقم هاتفك',
            hint: '100 123 4567',
            errorText: _phoneError,
            textInputAction: TextInputAction.done,
            onChanged: (_) {
              if (_phoneError != null) setState(() => _phoneError = null);
            },
            onSubmitted: (_) => _submit(),
          ),
        ],
      ),
      bottomAction: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          AuthButtonPrimary(
            label: 'متابعة',
            onPressed: _submit,
          ),
          const SizedBox(height: 14),
          const AuthTermsFooter(),
        ],
      ),
    );
  }
}
