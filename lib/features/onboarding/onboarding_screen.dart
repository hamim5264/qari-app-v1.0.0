import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qari/features/onboarding/widgets/onboarding_premium_page.dart';
import 'package:qari/features/onboarding/widgets/onboarding_progress_page.dart';
import '../../core/localization/app_localizations.dart';
import '../auth/state/auth_state.dart';
import 'widgets/onboarding_page.dart';
import 'widgets/language_selector.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  final PageController _controller = PageController();
  int currentPage = 0;

  void nextPage() async {
    if (currentPage < 3) {
      _controller.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      ref.read(authProvider.notifier).setOnboardingDone();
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
