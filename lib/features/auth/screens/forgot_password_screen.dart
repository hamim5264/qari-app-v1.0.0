import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/localization/app_localizations.dart';
import '../controller/auth_controller.dart';
import '../widgets/auth_textfield.dart';
import '../widgets/auth_button.dart';

class ForgotPasswordScreen extends ConsumerWidget {
  final emailCtrl = TextEditingController();

  ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final state = ref.watch(authControllerProvider);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 80),

            Text(
              t.t("forgot_password"),
              style: const TextStyle(fontSize: 28),
            ),

            const SizedBox(height: 20),

            AuthTextField(
              hint: t.t("email"),
              icon: Icons.email,
              controller: emailCtrl,
            ),

            const SizedBox(height: 30),

            AuthButton(
              text: t.t("continue"),
              isLoading: state.isLoading,
              onPressed: () async {
                await ref
                    .read(authControllerProvider.notifier)
                    .forgotPassword(emailCtrl.text.trim());
              },
            ),
          ],
        ),
      ),
    );
  }
}