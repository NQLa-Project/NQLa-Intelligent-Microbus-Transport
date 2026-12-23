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

/// `03 — Sign In · تسجيل الدخول` (Figma `91:322` Light / `91:586` Dark).
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  String? _phoneError;
  String? _passwordError;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    _phoneFocus.dispose();
    _passwordFocus.dispose();
    super.dispose();
  }

  void _handleBack() {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go(AppRoutes.welcome);
    }
  }

  void _submit() {
    final rawPhone = _phoneController.text.trim();
    final password = _passwordController.text;

    String? phoneError;
    String? passwordError;

    if (!AuthFlowController.isValidEgyptianMobile(rawPhone)) {
      phoneError = 'أدخل رقم موبايل مصري صحيح (10 أرقام بعد +20)';
    }
    if (password.length < 6) {
      passwordError = 'كلمة السر يجب ألا تقل عن 6 أحرف';
    }

    if (phoneError != null || passwordError != null) {
      setState(() {
        _phoneError = phoneError;
        _passwordError = passwordError;
      });
      return;
    }

    FocusScope.of(context).unfocus();
    context.read<AuthFlowController>().startSignIn(rawPhone: rawPhone);
    context.push(AppRoutes.verifyPhone);
  }

  @override
  Widget build(BuildContext context) {
    final colors = NqThemeColors.of(context);

    return AuthScreenScaffold(
      content: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          AuthTopBar(
            onBack: _handleBack,
            trailing: AuthTopBarPill(
              label: 'اشتراك',
              onPressed: () => context.pushReplacement(AppRoutes.signUp),
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'تسجيل الدخول',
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
            textInputAction: TextInputAction.next,
            onChanged: (_) {
              if (_phoneError != null) setState(() => _phoneError = null);
            },
            onSubmitted: (_) => _passwordFocus.requestFocus(),
          ),
          const SizedBox(height: 20),
          AuthTextInput(
            controller: _passwordController,
            focusNode: _passwordFocus,
            label: 'أدخل رقمك السري',
            hint: 'كلمة السر',
            isPassword: true,
            errorText: _passwordError,
            textInputAction: TextInputAction.done,
            autofillHints: const <String>[AutofillHints.password],
            onChanged: (_) {
              if (_passwordError != null) setState(() => _passwordError = null);
            },
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: 20),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: InkWell(
              onTap: () => context.push(AppRoutes.forgotPassword),
              borderRadius: BorderRadius.circular(8),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Text(
                  'نسيت كلمة السر؟',
                  style: TextStyle(
                    color: colors.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    height: 22 / 15,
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
