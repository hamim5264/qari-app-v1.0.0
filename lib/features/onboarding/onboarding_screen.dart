import 'package:flutter/material.dart';
import 'package:qari/features/onboarding/widgets/onboarding_premium_page.dart';
import 'package:qari/features/onboarding/widgets/onboarding_progress_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../core/localization/app_localizations.dart';
import '../auth/screens/login_screen.dart';
import 'widgets/onboarding_page.dart';
import 'widgets/language_selector.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentPage = 0;

  void nextPage() async {
    if (currentPage < 3) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      final prefs = await SharedPreferences.getInstance();

      /// ✅ Save onboarding completed
      await prefs.setBool("onboarding_done", true);

      /// ✅ Navigate to Login
      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return Scaffold(
      body: Stack(
        children: [
          PageView(
            controller: _controller,
            onPageChanged: (index) {
              setState(() => currentPage = index);
            },
            children: [
              WelcomePage(onStart: nextPage),

              OnboardingPage(
                isMicPage: true,
                title: t.t("recite_title"),
                subtitle: "",
                titleFontSize: 24,
                onContinue: nextPage,
                currentPage: currentPage,
              ),

              OnboardingPremiumPage(
                onContinue: nextPage,
                currentPage: currentPage,
              ),

              OnboardingProgressPage(
                onContinue: nextPage,
                currentPage: currentPage,
              ),
            ],
          ),

          Positioned(
            top: 50,
            right: Directionality.of(context) == TextDirection.ltr ? 20 : null,
            left: Directionality.of(context) == TextDirection.rtl ? 20 : null,
            child: const LanguageSelector(),
          ),
        ],
      ),
    );
  }
}
