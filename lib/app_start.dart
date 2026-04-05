import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/auth/screens/login_screen.dart';

class AppStart extends StatefulWidget {
  const AppStart({super.key});

  @override
  State<AppStart> createState() => _AppStartState();
}

class _AppStartState extends State<AppStart> {
  bool? isOnboardingDone;

  @override
  void initState() {
    super.initState();
    checkOnboarding();
  }

  Future<void> checkOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    final done = prefs.getBool("onboarding_done") ?? false;

    setState(() {
      isOnboardingDone = done;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (isOnboardingDone == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return isOnboardingDone!
        ? const LoginScreen()
        : const OnboardingScreen();
  }
}