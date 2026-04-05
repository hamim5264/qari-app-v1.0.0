import 'package:flutter/material.dart';
import 'package:qari/core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import 'onboarding_card.dart';
import 'onboarding_indicator.dart';

class OnboardingProgressPage extends StatelessWidget {
  final VoidCallback onContinue;
  final int currentPage;

  const OnboardingProgressPage({
    super.key,
    required this.onContinue,
    required this.currentPage,
  });

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    return SafeArea(
      child: Column(
        children: [
          const Spacer(),

          OnboardingCard(
            child: Column(
              textDirection: Directionality.of(context),
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  textDirection: Directionality.of(context),
                  children: [
                    Text(t.t("weekly_activity")),
                    const Spacer(),
                    Icon(
                      Icons.calendar_month_outlined,
                      color: Theme.of(context).brightness == Brightness.dark
                          ? Colors.white54
                          : AppColors.primary,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      t.t("this_week"),
                      style: TextStyle(
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white54
                            : AppColors.primary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    _Bar(60),
                    _Bar(50),
                    _Bar(70),
                    _Bar(50),
                    _Bar(70),
                    _Bar(40),
                    _Bar(25),
                  ],
                ),

                const SizedBox(height: 12),

                Center(
                  child: Text(
                    t.t("weekly_read_time"),
                    style: TextStyle(fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),

          Text(t.t("auto_tracking"), textAlign: TextAlign.center),

          const SizedBox(height: 80),

          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(horizontal: 40),
            color: Colors.grey.shade400,
          ),

          const SizedBox(height: 20),

          Text(
            t.t("progress"),
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Text(t.t("motivation_desc"), textAlign: TextAlign.center),
          ),

          const Spacer(),
          OnboardingIndicator(currentPage: currentPage),

          const SizedBox(height: 16),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: ElevatedButton(
              onPressed: onContinue,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 55),
                backgroundColor: const Color(0xFF0F6F5C),
              ),
              child: Text(
                t.t("continue"),
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }
}

class _Bar extends StatelessWidget {
  final double height;

  const _Bar(this.height);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 40,
      height: height,
      decoration: BoxDecoration(
        color: const Color(0xFF0F6F5C),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}
