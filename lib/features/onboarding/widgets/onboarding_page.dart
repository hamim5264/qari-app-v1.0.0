import 'package:flutter/material.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../../../core/localization/app_localizations.dart';
import 'onboarding_indicator.dart';

class WelcomePage extends StatelessWidget {
  final VoidCallback onStart;

  const WelcomePage({super.key, required this.onStart});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: Image.asset(
            'assets/images/others/onboarding_background.jpg',
            fit: BoxFit.cover,
          ),
        ),

        Positioned.fill(
          child: Container(color: Colors.black.withOpacity(0.35)),
        ),

        SafeArea(
          child: Column(
            children: [
              const SizedBox(height: 40),

              const Spacer(),

              Text(
                AppLocalizations.of(context)!.t("welcome"),
                style: const TextStyle(
                  fontFamily: "Playfair",
                  fontSize: 28,
                  color: Colors.white70,
                ),
              ),

              const SizedBox(height: 20),

              Image.asset('assets/images/logo/qari_logo.png', width: 160),

              const SizedBox(height: 20),

              const Text(
                "QARI 24/7",
                style: TextStyle(
                  fontFamily: "Cinzel",
                  fontSize: 32,
                  color: Color(0xFFD4AF37),
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 16),

              Text(
                AppLocalizations.of(context)!.t("recite"),
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
              ),

              const Spacer(),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: ElevatedButton(
                  onPressed: onStart,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white.withValues(alpha: 0.1),
                    minimumSize: const Size(double.infinity, 55),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: Text(
                    AppLocalizations.of(context)!.t("get_started"),
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ],
    );
  }
}

class OnboardingPage extends StatefulWidget {
  final String title;
  final String subtitle;
  final bool isMicPage;
  final VoidCallback? onContinue;
  final double? titleFontSize;
  final int currentPage;

  const OnboardingPage({
    super.key,
    required this.title,
    required this.subtitle,
    this.isMicPage = false,
    this.onContinue,
    this.titleFontSize,
    required this.currentPage,
  });

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  bool micGranted = false;

  late stt.SpeechToText _speech;
  bool isListening = false;
  String spokenText = '';

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  Future<void> startListening() async {
    final permission = await Permission.microphone.request();
    if (!permission.isGranted) return;

    bool available = await _speech.initialize();

    if (available) {
      setState(() => isListening = true);

      _speech.listen(
        onResult: (result) {
          setState(() {
            spokenText = result.recognizedWords.toLowerCase();
          });

          checkMatch();
        },
      );
    }
  }

  void checkMatch() {
    if (spokenText.contains("bismillah") &&
        spokenText.contains("rahman") &&
        spokenText.contains("rahim")) {
      setState(() {
        micGranted = true;
        isListening = false;
      });

      _speech.stop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEnabled = widget.isMicPage ? micGranted : widget.onContinue != null;
    final t = AppLocalizations.of(context)!;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.isMicPage)
                      Text(
                        AppLocalizations.of(context)!.t("recite"),
                        style: TextStyle(fontSize: 14),
                        textAlign: TextAlign.center,
                      ),

                    const SizedBox(height: 20),

                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                        vertical: 20,
                        horizontal: 16,
                      ),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: Theme.of(context).brightness == Brightness.dark
                              ? Colors.white24
                              : Colors.grey.shade400,
                        ),
                      ),
                      child: Column(
                        children: [
                          GestureDetector(
                            onTap: widget.isMicPage ? startListening : null,
                            child: Container(
                              height: 90,
                              width: 90,
                              decoration: BoxDecoration(
                                color: isListening
                                    ? Colors.red
                                    : const Color(0xFF0F6F5C),
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.green.withValues(alpha: 0.4),
                                    blurRadius: 25,
                                    spreadRadius: 6,
                                  ),
                                ],
                              ),
                              child: Icon(
                                isListening ? Icons.mic : Icons.mic_none,
                                color: Colors.white,
                                size: 36,
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          const Text(
                            "بِسْمِ ٱللّٰهِ ٱلرَّحْمٰنِ ٱلرَّحِيمِ",
                            textAlign: TextAlign.center,
                            style: TextStyle(fontSize: 18),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 80),

                    Text(
                      widget.title,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: widget.titleFontSize ?? 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),

                    if (widget.subtitle.isNotEmpty)
                      Text(
                        widget.subtitle,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 20),
            child: Column(
              children: [
                OnboardingIndicator(currentPage: widget.currentPage),

                const SizedBox(height: 16),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: isEnabled ? widget.onContinue : null,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: isEnabled
                          ? const Color(0xFF0F6F5C)
                          : Colors.grey.shade400,
                      minimumSize: const Size(double.infinity, 52),
                    ),
                    child: Text(
                      t.t("continue"),
                      style: TextStyle(
                        color: isEnabled
                            ? Colors.white
                            : Colors.white.withValues(alpha: 0.5),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 10),

                if (widget.isMicPage)
                  GestureDetector(
                    onTap: widget.onContinue,
                    child: Text(
                      t.t("skip"),
                      style: const TextStyle(fontSize: 12),
                      textAlign: TextAlign.center,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
