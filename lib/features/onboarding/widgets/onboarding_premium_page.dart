import 'package:flutter/material.dart';
import '../../../core/localization/app_localizations.dart';
import 'onboarding_card.dart';
import 'onboarding_indicator.dart';

class OnboardingPremiumPage extends StatelessWidget {
  final VoidCallback onContinue;
  final int currentPage;

  const OnboardingPremiumPage({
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
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  textDirection: Directionality.of(context),
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text("1", style: TextStyle(fontSize: 12)),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: RichText(
                        textAlign: TextAlign.right,
                        text: TextSpan(
                          style: TextStyle(
                            fontSize: 18,
                            color: Theme.of(
                              context,
                            ).textTheme.bodyMedium?.color,
                          ),
                          children: const [
                            TextSpan(text: "قُلْ هُوَ اللّٰهُ "),
                            TextSpan(
                              text: "أَحَدٌ",
                              style: TextStyle(
                                color: Colors.red,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                Row(
                  textDirection: Directionality.of(context),
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade400),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: const Text(
                        "112:1",
                        style: TextStyle(fontSize: 12),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      t.t("incorrect_words"),
                      style: const TextStyle(fontWeight: FontWeight.w500),
                      textDirection: TextDirection.rtl,
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Theme.of(context).brightness == Brightness.dark
                        ? Colors.white10
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    children: [
                      Row(
                        textDirection: Directionality.of(context),
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(t.t("expected")),
                          Text(
                            "قُلْ هُوَ اللّٰهُ أَحَدٌ",
                            textDirection: TextDirection.rtl,
                          ),
                        ],
                      ),

                      const Divider(height: 20),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(t.t("recited")),
                          Text(
                            "قُلْ هُوَ اللّٰهُ الصَّمَدُ",
                            textDirection: TextDirection.rtl,
                            style: TextStyle(color: Colors.red),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                Center(
                  child: Text(
                    t.t("demo_only"),
                    style: TextStyle(fontWeight: FontWeight.w500),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 80),

          Container(
            height: 1,
            margin: const EdgeInsets.symmetric(horizontal: 40),
            color: Colors.grey.shade400,
          ),

          const SizedBox(height: 20),

          Text(
            t.t("premium"),
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            textAlign: TextAlign.center,
          ),

          const SizedBox(height: 10),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("• ${t.t("supervision")}", textAlign: TextAlign.start),
                Text(
                  "• ${t.t("mistake_detection")}",
                  textAlign: TextAlign.start,
                ),
                Text(
                  "• ${t.t("tashkeel_mistakes")}",
                  textAlign: TextAlign.start,
                ),
              ],
            ),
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
