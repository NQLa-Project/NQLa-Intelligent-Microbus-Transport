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

/// `04 — Sign Up · اشتراك` (Figma `91:377`).
class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  final FocusNode _nameFocus = FocusNode();
  final FocusNode _phoneFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();

  AuthRole _selectedRole = AuthRole.rider;
  String? _nameError;
  String? _phoneError;
  String? _passwordError;

  @override
  void initState() {
    super.initState();
    _selectedRole = context.read<AuthFlowController>().role;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
    _nameFocus.dispose();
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
    final fullName = _nameController.text.trim();
    final rawPhone = _phoneController.text.trim();
    final password = _passwordController.text;

    String? nameError;
    String? phoneError;
    String? passwordError;

    if (fullName.length < 2) {
      nameError = 'أدخل اسمك بالكامل';
    }
    if (!AuthFlowController.isValidEgyptianMobile(rawPhone)) {
      phoneError = 'أدخل رقم موبايل مصري صحيح (10 أرقام بعد +20)';
    }
    if (password.length < 8) {
      passwordError = 'كلمة السر يجب أن تكون 8 أحرف على الأقل';
    }

    if (nameError != null || phoneError != null || passwordError != null) {
      setState(() {
        _nameError = nameError;
        _phoneError = phoneError;
        _passwordError = passwordError;
      });
      return;
    }

    FocusScope.of(context).unfocus();
    context.read<AuthFlowController>().startSignUp(
          role: _selectedRole,
          fullName: fullName,
          rawPhone: rawPhone,
        );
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
              label: 'تسجيل الدخول',
              onPressed: () => context.pushReplacement(AppRoutes.signIn),
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'اشتراك',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: colors.textPrimary,
              fontSize: 26,
              fontWeight: FontWeight.w700,
              height: 38 / 26,
              letterSpacing: 0,
            ),
          ),
          const SizedBox(height: 16),
          _RoleSegmentedControl(
            selected: _selectedRole,
            onChanged: (role) {
              setState(() => _selectedRole = role);
              context.read<AuthFlowController>().setRole(role);
            },
          ),
          const SizedBox(height: 16),
          AuthTextInput(
            controller: _nameController,
            focusNode: _nameFocus,
            label: 'الاسم بالكامل',
            hint: 'مثال: أحمد محمود',
            errorText: _nameError,
            keyboardType: TextInputType.name,
            textInputAction: TextInputAction.next,
            autofillHints: const <String>[AutofillHints.name],
            onChanged: (_) {
              if (_nameError != null) setState(() => _nameError = null);
            },
            onSubmitted: (_) => _phoneFocus.requestFocus(),
          ),
          const SizedBox(height: 16),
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
          const SizedBox(height: 16),
          AuthTextInput(
            controller: _passwordController,
            focusNode: _passwordFocus,
            label: 'كلمة السر',
            hint: '8 أحرف على الأقل',
            isPassword: true,
            errorText: _passwordError,
            textInputAction: TextInputAction.done,
            autofillHints: const <String>[AutofillHints.newPassword],
            onChanged: (_) {
              if (_passwordError != null) setState(() => _passwordError = null);
            },
            onSubmitted: (_) => _submit(),
          ),
        ],
      ),
      bottomAction: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          AuthButtonPrimary(
            label: 'المتابعة برقم الهاتف',
            onPressed: _submit,
          ),
          const SizedBox(height: 14),
          const AuthTermsFooter(),
        ],
      ),
    );
  }
}

/// Role selector pill (`Role Segmented Control`, Figma `91:400`).
/// RTL order: `راكب` on the right (default selected), `سواق` on the left.
class _RoleSegmentedControl extends StatelessWidget {
  const _RoleSegmentedControl({
    required this.selected,
    required this.onChanged,
  });

  final AuthRole selected;
  final ValueChanged<AuthRole> onChanged;

  @override
  Widget build(BuildContext context) {
    final colors = NqThemeColors.of(context);

    return Container(
      height: 44,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: colors.surfaceRaised,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.borderDefault, width: 1),
      ),
      child: Row(
        children: <Widget>[
          Expanded(
            child: _SegmentOption(
              label: AuthRole.rider.labelAr,
              isSelected: selected == AuthRole.rider,
              onTap: () => onChanged(AuthRole.rider),
            ),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: _SegmentOption(
              label: AuthRole.driver.labelAr,
              isSelected: selected == AuthRole.driver,
              onTap: () => onChanged(AuthRole.driver),
            ),
          ),
        ],
      ),
    );
  }
}

class _SegmentOption extends StatelessWidget {
  const _SegmentOption({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = NqThemeColors.of(context);

    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: isSelected ? colors.surface : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: isSelected ? colors.borderDefault : Colors.transparent,
              width: 1,
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? colors.textPrimary : colors.textSecondary,
              fontSize: 14,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              height: 20 / 14,
              letterSpacing: 0,
            ),
          ),
        ),
      ),
    );
  }
}
