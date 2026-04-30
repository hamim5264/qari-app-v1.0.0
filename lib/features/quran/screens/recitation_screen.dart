import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import '../state/quran_state.dart';
import '../state/voice_evaluation_state.dart';
import '../models/surah_model.dart';
import '../widgets/ayah_list_item.dart';

class RecitationScreen extends ConsumerStatefulWidget {
  final Surah surah;
  const RecitationScreen({super.key, required this.surah});

  @override
  ConsumerState<RecitationScreen> createState() => _RecitationScreenState();
}

class _RecitationScreenState extends ConsumerState<RecitationScreen> {
  bool _showListenReciteToggle = false;
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(quranProvider.notifier).selectSurah(widget.surah.number));
  }

  @override
  Widget build(BuildContext context) {
    final quranState = ref.watch(quranProvider);
    final voiceState = ref.watch(voiceEvaluationProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                const SizedBox(height: 80), // Space for floating header
                _buildSurahHeader(quranState.selectedSurah, isDark),
                Expanded(
                  child: quranState.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : _buildAyahListView(quranState.selectedSurah, voiceState.result, isDark),
                ),
                const SizedBox(height: 100), // padding for floating bar
              ],
            ),
            // Floating Top Header
            Positioned(
              top: 10,
              left: 10,
              right: 10,
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back_ios, color: isDark ? Colors.white : Colors.black, size: 20),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E1E1E) : Colors.grey[200],
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  widget.surah.nameEn,
                                  style: TextStyle(
                                    color: isDark ? Colors.white : Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                Text(
                                  "Page 1",
                                  style: TextStyle(
                                    color: isDark ? Colors.white54 : Colors.black54,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.search, color: isDark ? Colors.white : Colors.black, size: 20),
                            onPressed: () => _showSearchSheet(context, ref, isDark, t),
                          ),
                        ],
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(Icons.bookmark_border, color: isDark ? Colors.white : Colors.black, size: 24),
                    onPressed: () {},
                  ),
                  IconButton(
                    icon: Icon(Icons.settings_outlined, color: isDark ? Colors.white : Colors.black, size: 24),
                    onPressed: () => _showSettingsBottomSheet(context, ref, quranState, t, isDark),
                  ),
                ],
              ),
            ),
            // Floating Control Panel
            Positioned(
              bottom: 30,
              left: 20,
              right: 20,
              child: _buildControlPanel(voiceState, t, isDark),
            ),
            if (_showListenReciteToggle && !voiceState.isRecording)
              Positioned(
                bottom: 100,
                left: 0,
                right: 0,
                child: Center(
                  child: _buildListenReciteToggle(isDark, voiceState),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildSurahHeader(SurahDetail? surah, bool isDark) {
    if (surah == null) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      height: 90,
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF121212),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.white10, width: 1),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // The ornate inner frame
          Positioned.fill(
            child: CustomPaint(
              painter: OrnateFramePainter(),
            ),
          ),
          Text(
            surah.nameAr,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 32,
              fontFamily: 'Cinzel',
              fontWeight: FontWeight.w400,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildAyahListView(SurahDetail? surah, Map<String, dynamic>? evaluationResult, bool isDark) {
    if (surah == null) return const SizedBox.shrink();
    final quranState = ref.watch(quranProvider);
    
    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      itemCount: surah.ayahs.length,
      itemBuilder: (context, index) {
        final ayah = surah.ayahs[index];
        return AyahListItem(
          ayah: ayah,
          showTranslation: quranState.showTranslation,
          showVerses: quranState.showVerses,
          isDark: isDark,
          fontSize: quranState.fontSize,
          evaluationResult: evaluationResult,
        );
      },
    );
  }

  Widget _buildControlPanel(VoiceEvaluationState state, AppLocalizations t, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.black87,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _buildIconButton(Icons.music_note_outlined, isDark, forFloatingBar: true),
          _buildIconButton(Icons.bookmark_border, isDark, forFloatingBar: true),
          _buildMicButton(state),
          _buildIconButton(Icons.pause_circle_outline, isDark, forFloatingBar: true),
          _buildIconButton(
            Icons.visibility_outlined, 
            isDark, 
            forFloatingBar: true,
            onPressed: () => _showAdvanceMemorizationModeSheet(isDark),
          ),
        ],
      ),
    );
  }

  Widget _buildIconButton(IconData icon, bool isDark, {bool forFloatingBar = false, VoidCallback? onPressed}) {
    return IconButton(
      icon: Icon(icon, color: forFloatingBar ? Colors.white70 : (isDark ? Colors.white70 : Colors.black87), size: 24),
      onPressed: onPressed ?? () {},
    );
  }

  Widget _buildMicButton(VoiceEvaluationState state) {
    return GestureDetector(
      onTap: () {
        final notifier = ref.read(voiceEvaluationProvider.notifier);
        if (state.isRecording) {
          notifier.stopAndEvaluate(
            surahNumber: widget.surah.number,
            ayahStart: 1, 
            ayahEnd: 10,
          );
        } else {
          setState(() {
            _showListenReciteToggle = !_showListenReciteToggle;
          });
        }
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: state.isRecording ? Colors.red : AppColors.primary,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: (state.isRecording ? Colors.red : AppColors.primary).withOpacity(0.3),
              blurRadius: 15,
              spreadRadius: 2,
            )
          ],
        ),
        child: state.isProcessing 
          ? const SizedBox(width: 32, height: 32, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3))
          : Icon(
              state.isRecording ? Icons.stop_rounded : (_showListenReciteToggle ? Icons.close : Icons.mic_rounded),
              color: Colors.white,
              size: 32,
            ),
      ),
    );
  }

  Widget _buildListenReciteToggle(bool isDark, VoiceEvaluationState state) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () {
              setState(() => _showListenReciteToggle = false);
              // Listen logic
            },
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(shape: BoxShape.circle, color: isDark ? Colors.white10 : Colors.grey[200]),
              child: Icon(Icons.play_arrow_rounded, color: isDark ? Colors.white : Colors.black),
            ),
          ),
          const SizedBox(height: 16),
          GestureDetector(
            onTap: () {
              setState(() => _showListenReciteToggle = false);
              _showMistakeDetectionInfoSheet(isDark); // Call info sheet on first recite
              ref.read(voiceEvaluationProvider.notifier).startRecording();
            },
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(shape: BoxShape.circle, color: isDark ? Colors.white10 : Colors.grey[200]),
              child: Icon(Icons.mic_none_rounded, color: isDark ? Colors.white : Colors.black),
            ),
          ),
        ],
      ),
    );
  }

  void _showSettingsBottomSheet(BuildContext context, WidgetRef ref, QuranState quranState, AppLocalizations t, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isScrollControlled: true,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final currentState = ref.watch(quranProvider);
            return Padding(
              padding: EdgeInsets.only(
                left: 24.0, right: 24.0, top: 24.0,
                bottom: MediaQuery.of(context).viewInsets.bottom + 40,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        "Mushaf Layout",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black,
                        ),
                      ),
                      IconButton(
                        icon: Icon(Icons.close, color: isDark ? Colors.white70 : Colors.black54),
                        onPressed: () => Navigator.pop(context),
                      )
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "Reading Layout",
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Select how you wish to read the Quran.",
                    style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                  ),
                  const SizedBox(height: 16),
                  
                  // Radio Options
                  _buildLayoutOption(
                    title: "Book",
                    subtitle: "Indopak Mushaf (Naskh)",
                    icon: Icons.menu_book_rounded,
                    value: ReadingLayoutType.book,
                    groupValue: currentState.readingLayout,
                    isDark: isDark,
                    onChanged: (val) {
                      if (val != null) ref.read(quranProvider.notifier).updateReadingLayout(val);
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildLayoutOption(
                    title: "Quran Text",
                    subtitle: "Resizable Quran Text",
                    icon: Icons.text_fields_rounded,
                    value: ReadingLayoutType.quranText,
                    groupValue: currentState.readingLayout,
                    isDark: isDark,
                    onChanged: (val) {
                      if (val != null) ref.read(quranProvider.notifier).updateReadingLayout(val);
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildLayoutOption(
                    title: "Translation",
                    subtitle: "Dr. Mustafa Khattab, The Clear Quran",
                    icon: Icons.g_translate_rounded,
                    value: ReadingLayoutType.translation,
                    groupValue: currentState.readingLayout,
                    isDark: isDark,
                    onChanged: (val) {
                      if (val != null) ref.read(quranProvider.notifier).updateReadingLayout(val);
                    },
                  ),

                  // Dynamic Elements
                  if (currentState.readingLayout != ReadingLayoutType.book) ...[
                    const SizedBox(height: 24),
                    Text(
                      "Font Size - Quranic Arabic",
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
                    ),
                    Slider(
                      value: currentState.fontSize,
                      min: 16.0,
                      max: 48.0,
                      activeColor: Colors.white,
                      inactiveColor: Colors.grey[800],
                      onChanged: (val) {
                        ref.read(quranProvider.notifier).updateFontSize(val);
                      },
                    ),
                  ],

                  if (currentState.readingLayout == ReadingLayoutType.translation) ...[
                    const SizedBox(height: 16),
                    Text(
                      "Arabic Verse",
                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: isDark ? Colors.white : Colors.black),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Arabic Verse", style: TextStyle(color: isDark ? Colors.white : Colors.black)),
                          Icon(Icons.keyboard_arrow_down, color: isDark ? Colors.white54 : Colors.black54),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            );
          }
        );
      },
    );
  }

  Widget _buildLayoutOption({
    required String title,
    required String subtitle,
    required IconData icon,
    required ReadingLayoutType value,
    required ReadingLayoutType groupValue,
    required bool isDark,
    required ValueChanged<ReadingLayoutType?> onChanged,
  }) {
    final isSelected = value == groupValue;
    return InkWell(
      onTap: () => onChanged(value),
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
          borderRadius: BorderRadius.circular(16),
          border: isSelected ? Border.all(color: Colors.amber, width: 1.5) : Border.all(color: Colors.transparent),
        ),
        child: Row(
          children: [
            Icon(icon, color: isDark ? Colors.white : Colors.black, size: 24),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  Text(
                    subtitle,
                    style: TextStyle(color: Colors.grey[500], fontSize: 12),
                  ),
                ],
              ),
            ),
            Icon(
              isSelected ? Icons.radio_button_checked : Icons.radio_button_unchecked,
              color: isSelected ? Colors.amber : (isDark ? Colors.grey[700] : Colors.grey[400]),
            ),
          ],
        ),
      ),
    );
  }

  void _showSearchSheet(BuildContext context, WidgetRef ref, bool isDark, AppLocalizations t) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.9,
          minChildSize: 0.5,
          maxChildSize: 0.95,
          expand: false,
          builder: (context, scrollController) {
            final quranState = ref.watch(quranProvider);
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[600], borderRadius: BorderRadius.circular(2))),
                  ),
                  const SizedBox(height: 16),
                  Text("Search", style: TextStyle(color: isDark ? Colors.white : Colors.black, fontSize: 22, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  TextField(
                    decoration: InputDecoration(
                      hintText: "e.g. Al-Fatihah, 1:4, juz12...",
                      hintStyle: TextStyle(color: Colors.grey[500]),
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      suffixIcon: const Icon(Icons.mic, color: AppColors.primary),
                      filled: true,
                      fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text("Recently Read", style: TextStyle(color: isDark ? Colors.white70 : Colors.black54, fontSize: 14)),
                  const SizedBox(height: 12),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildRecentChip("Al-Fatihah", "PG 1", isDark),
                        const SizedBox(width: 12),
                        _buildRecentChip("Al-Muddaththir", "PG 443", isDark),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text("Chapter and Juz Lists", style: TextStyle(color: isDark ? Colors.white70 : Colors.black54, fontSize: 14)),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(color: Colors.white.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white24)),
                          alignment: Alignment.center,
                          child: const Text("Chapters", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(color: Colors.transparent, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white24)),
                          alignment: Alignment.center,
                          child: const Text("Parts", style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Short By", style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                      Text("According ↓", style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Show in Progress", style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                      Text("Memorization ↓", style: TextStyle(color: Colors.grey[500], fontSize: 12)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Expanded(
                    child: ListView.separated(
                      controller: scrollController,
                      itemCount: quranState.surahs.length,
                      separatorBuilder: (context, index) => Divider(color: Colors.grey.withOpacity(0.2), height: 1),
                      itemBuilder: (context, index) {
                        final surah = quranState.surahs[index];
                        return ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: Text(
                            "\${surah.number}",
                            style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          title: Text(
                            surah.nameEn,
                            style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold),
                          ),
                          subtitle: Text(
                            "\${surah.ayahCount} Verses • \${surah.revelationType == 'Meccan' ? 'Meccan' : 'Medinan'}",
                            style: TextStyle(color: Colors.grey[500], fontSize: 12),
                          ),
                          trailing: Text(
                            surah.nameAr,
                            style: TextStyle(color: isDark ? Colors.white : Colors.black, fontSize: 20, fontFamily: 'Cinzel'),
                          ),
                          onTap: () {
                            Navigator.pop(context);
                            ref.read(quranProvider.notifier).selectSurah(surah.number);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildRecentChip(String surah, String page, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white24 : Colors.black12),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.history, size: 16, color: Colors.grey[400]),
          const SizedBox(width: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(surah, style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 14)),
              Text(page, style: TextStyle(color: Colors.grey[500], fontSize: 10)),
            ],
          ),
          const SizedBox(width: 16),
          Icon(Icons.chevron_right, size: 18, color: Colors.grey[400]),
        ],
      ),
    );
  }

  void _showMistakeDetectionInfoSheet(bool isDark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[600], borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primary.withOpacity(0.1)),
                child: const Icon(Icons.psychology_rounded, size: 40, color: AppColors.primary),
              ),
              const SizedBox(height: 24),
              Text(
                "Memorization Mistake Detection",
                style: TextStyle(color: isDark ? Colors.white : Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                "Practice and improve your memorization\nwith QARI AI",
                style: TextStyle(color: Colors.grey[500], fontSize: 12),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              _buildFeatureList(
                title: "Qari Detects and highlights the recitation of:",
                items: ["Incorrect, missed and extra words", "Incorrect Tashkeel"],
                isDark: isDark,
              ),
              const SizedBox(height: 24),
              _buildFeatureList(
                title: "You'll be alerted every time you make a mistake",
                items: ["Mistake highlighted in red", "Device Vibration", "Sound Effect"],
                isDark: isDark,
                iconData: Icons.vibration,
              ),
              const SizedBox(height: 24),
              _buildFeatureList(
                title: "Perfect verse",
                items: ["View Past Mistake to review and revise", "See similar phrases"],
                isDark: isDark,
                iconData: Icons.menu,
              ),
              const SizedBox(height: 32),
              Text(
                "Qari does not detect Tajweed mistakes but this feature is in development inshaAllah",
                style: TextStyle(color: Colors.grey[600], fontSize: 10, fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Get Started", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  void _showAdvanceMemorizationModeSheet(bool isDark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? const Color(0xFF1E1E1E) : Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(child: Container(width: 40, height: 4, decoration: BoxDecoration(color: Colors.grey[600], borderRadius: BorderRadius.circular(2)))),
              const SizedBox(height: 32),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(shape: BoxShape.circle, color: AppColors.primary.withOpacity(0.1)),
                child: const Icon(Icons.visibility_off_rounded, size: 40, color: AppColors.primary),
              ),
              const SizedBox(height: 24),
              Text(
                "Advance Memorization Mode",
                style: TextStyle(color: isDark ? Colors.white : Colors.black, fontSize: 18, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              Text(
                "An essential tool to revise and review\nyour memorization",
                style: TextStyle(color: Colors.grey[500], fontSize: 12),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              _buildFeatureList(
                title: "You'll be alerted every time you make a mistake",
                items: ["Hide the Script", "Show the script when needed", "Verse appear as you recite"],
                isDark: isDark,
              ),
              const SizedBox(height: 24),
              _buildFeatureList(
                title: "Perfect verse",
                items: ["Preview the next word", "Preview the next verse"],
                isDark: isDark,
                iconData: Icons.chevron_right,
              ),
              const SizedBox(height: 32),
              Text(
                "No more flipping between pages - QARI is a unique and engaging way to memorize the Quran anytime, anywhere!",
                style: TextStyle(color: Colors.grey[600], fontSize: 10, fontStyle: FontStyle.italic),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text("Get Started", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(height: 16),
            ],
          ),
        );
      },
    );
  }

  Widget _buildFeatureList({required String title, required List<String> items, required bool isDark, IconData iconData = Icons.check_circle}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 12)),
        const SizedBox(height: 12),
        ...items.map((item) => Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: Row(
                children: [
                  Icon(iconData, color: Colors.amber, size: 16),
                  const SizedBox(width: 12),
                  Expanded(child: Text(item, style: TextStyle(color: Colors.grey[400], fontSize: 12))),
                ],
              ),
            )),
      ],
    );
  }
}

class OrnateFramePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.white.withOpacity(0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.2;

    final ornatePaint = Paint()
      ..color = Colors.white.withOpacity(0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;

    // Outer double border
    canvas.drawRRect(RRect.fromLTRBR(2, 2, size.width - 2, size.height - 2, const Radius.circular(6)), paint);
    canvas.drawRRect(RRect.fromLTRBR(6, 6, size.width - 6, size.height - 6, const Radius.circular(4)), ornatePaint);

    // Corner Ornaments
    _drawCorner(canvas, Offset(10, 10), 0, ornatePaint);
    _drawCorner(canvas, Offset(size.width - 10, 10), 1.57, ornatePaint);
    _drawCorner(canvas, Offset(10, size.height - 10), 4.71, ornatePaint);
    _drawCorner(canvas, Offset(size.width - 10, size.height - 10), 3.14, ornatePaint);

    // Center horizontal decorations
    double midY = size.height / 2;
    _drawHDecoration(canvas, Offset(20, midY), ornatePaint);
    _drawHDecoration(canvas, Offset(size.width - 20, midY), ornatePaint, flip: true);
  }

  void _drawCorner(Canvas canvas, Offset center, double rotation, Paint paint) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    canvas.rotate(rotation);
    
    Path path = Path();
    path.moveTo(0, 15);
    path.quadraticBezierTo(0, 0, 15, 0);
    path.moveTo(5, 15);
    path.quadraticBezierTo(5, 5, 15, 5);
    
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  void _drawHDecoration(Canvas canvas, Offset center, Paint paint, {bool flip = false}) {
    canvas.save();
    canvas.translate(center.dx, center.dy);
    if (flip) canvas.rotate(3.14);
    
    Path path = Path();
    path.moveTo(0, 0);
    path.lineTo(15, -5);
    path.lineTo(30, 0);
    path.lineTo(15, 5);
    path.close();
    
    canvas.drawPath(path, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
