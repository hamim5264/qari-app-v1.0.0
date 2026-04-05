import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/localization/app_localizations.dart';
import '../controller/auth_controller.dart';
import '../widgets/auth_textfield.dart';
import '../widgets/auth_button.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final emailCtrl = TextEditingController();
  final passCtrl = TextEditingController();

  bool obscure = true;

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
              t.t("login"),
              style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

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
              obscure: obscure,
              toggleVisibility: () {
                setState(() => obscure = !obscure);
              },
            ),

            const SizedBox(height: 30),

            AuthButton(
              text: t.t("login"),
              isLoading: state.isLoading,
              onPressed: () async {
                await ref.read(authControllerProvider.notifier).login(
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