import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../state/auth_state.dart';
import '../widgets/auth_textfield.dart';
import '../widgets/auth_button.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import '../../../core/utils/snackbar_utils.dart';
import 'login_screen.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final firstNameCtrl = TextEditingController();
  final lastNameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmPassCtrl = TextEditingController();
  bool obscure = true;
  bool obscureConfirm = true;

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final t = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // Listen for state changes
    ref.listen(authProvider, (previous, next) {
      if (next.error != null && next.error != previous?.error) {
        SnackbarUtils.showError(context, next.error!);
      }
      
      if (next.isAuthenticated && !(previous?.isAuthenticated ?? false)) {
        SnackbarUtils.showSuccess(context, "Account created successfully!");
        // Pop all the way back to AppStart which will show HomeScreen
        Navigator.of(context).popUntil((route) => route.isFirst);
      }
    });

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: isDark ? Colors.white : Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),
            Text(
              t.t('create_account'),
              style: TextStyle(
                color: isDark ? Colors.white : AppColors.lightTextPrimary,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              t.t('register_subtitle'),
              style: TextStyle(
                color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 40),
            Row(
              children: [
                Expanded(
                  child: AuthTextField(
                    hint: t.t('first_name'),
                    icon: Icons.person_outline,
                    controller: firstNameCtrl,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: AuthTextField(
                    hint: t.t('last_name'),
                    controller: lastNameCtrl,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            AuthTextField(
              hint: t.t('email'),
              icon: Icons.email_outlined,
              controller: emailCtrl,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            AuthTextField(
              hint: t.t('password'),
              icon: Icons.lock_outline,
              controller: passCtrl,
              isPassword: true,
              obscure: obscure,
              toggleVisibility: () => setState(() => obscure = !obscure),
            ),
            const SizedBox(height: 16),
            AuthTextField(
              hint: t.t('confirm_password'),
              icon: Icons.lock_outline,
              controller: confirmPassCtrl,
              isPassword: true,
              obscure: obscureConfirm,
              toggleVisibility: () => setState(() => obscureConfirm = !obscureConfirm),
            ),
            const SizedBox(height: 32),
            AuthButton(
              text: t.t('create_account'),
              isLoading: authState.isLoading,
              onPressed: () {
                if (passCtrl.text != confirmPassCtrl.text) {
                  SnackbarUtils.showError(context, t.t('password_mismatch'));
                  return;
                }
                
                ref.read(authProvider.notifier).register(
                  email: emailCtrl.text.trim(),
                  password: passCtrl.text.trim(),
                  firstName: firstNameCtrl.text.trim(),
                  lastName: lastNameCtrl.text.trim(),
                );
              },
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  t.t("have_account") + " ",
                  style: TextStyle(color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  },
                  child: const Text(
                    'Login',
                    style: TextStyle(color: AppColors.secondary, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              children: [
                Expanded(child: Divider(color: isDark ? Colors.grey : Colors.grey[300])),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    t.t('continue_with'),
                    style: TextStyle(color: isDark ? Colors.grey : Colors.grey[600]),
                  ),
                ),
                Expanded(child: Divider(color: isDark ? Colors.grey : Colors.grey[300])),
              ],
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _SocialCircleButton(
                  icon: Icons.g_mobiledata,
                  onPressed: () {
                    SnackbarUtils.showSnackbar(context, message: "this feature will be available in 2nd phase");
                  },
                ),
                const SizedBox(width: 24),
                _SocialCircleButton(
                  icon: Icons.apple,
                  onPressed: () {
                    SnackbarUtils.showSnackbar(context, message: "this feature will be available in 2nd phase");
                  },
                ),
              ],
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _SocialCircleButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onPressed;

  const _SocialCircleButton({required this.icon, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return GestureDetector(
      onTap: onPressed,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? Colors.white : Colors.grey[100],
          shape: BoxShape.circle,
          border: isDark ? null : Border.all(color: Colors.grey[300]!),
        ),
        child: Icon(icon, color: Colors.black, size: 30),
      ),
    );
  }
}
