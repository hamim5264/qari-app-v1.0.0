import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/localization/app_localizations.dart';
import '../controller/auth_controller.dart';
import '../widgets/auth_textfield.dart';
import '../widgets/auth_button.dart';

class SignupScreen extends ConsumerStatefulWidget {
  const SignupScreen({super.key});

  @override
  ConsumerState<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends ConsumerState<SignupScreen> {
  final nameCtrl = TextEditingController();
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final confirmCtrl = TextEditingController();

  bool obscure1 = true;
  bool obscure2 = true;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final state = ref.watch(authControllerProvider);

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 80),

            Text(
              t.t("create_account"),
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            AuthTextField(
              hint: t.t("name"),
              icon: Icons.person,
              controller: nameCtrl,
            ),

            const SizedBox(height: 16),

            AuthTextField(
              hint: t.t("email"),
              icon: Icons.email,
              controller: emailCtrl,
            ),

            const SizedBox(height: 16),

            AuthTextField(
              hint: t.t("password"),
              icon: Icons.lock,
              controller: passCtrl,
              isPassword: true,
              obscure: obscure1,
              toggleVisibility: () {
                setState(() => obscure1 = !obscure1);
              },
            ),

            const SizedBox(height: 16),

            AuthTextField(
              hint: t.t("confirm_password"),
              icon: Icons.lock,
              controller: confirmCtrl,
              isPassword: true,
              obscure: obscure2,
              toggleVisibility: () {
                setState(() => obscure2 = !obscure2);
              },
            ),

            const SizedBox(height: 30),

            AuthButton(
              text: t.t("create_account"),
              isLoading: state.isLoading,
              onPressed: () async {
                await ref.read(authControllerProvider.notifier).register(
                  name: nameCtrl.text.trim(),
                  email: emailCtrl.text.trim(),
                  password: passCtrl.text.trim(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}