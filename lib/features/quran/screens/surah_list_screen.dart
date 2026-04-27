import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import '../state/quran_state.dart';
import '../models/surah_model.dart';
import 'surah_detail_screen.dart';

class SurahListScreen extends ConsumerStatefulWidget {
  const SurahListScreen({super.key});

  @override
  ConsumerState<SurahListScreen> createState() => _SurahListScreenState();
}

class _SurahListScreenState extends ConsumerState<SurahListScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Surah> filteredSurahs = [];

  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(quranProvider.notifier).fetchSurahs());
  }

  @override
  Widget build(BuildContext context) {
    final quranState = ref.watch(quranProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    if (filteredSurahs.isEmpty && _searchController.text.isEmpty) {
      filteredSurahs = quranState.surahs;
    }

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          child: TextField(
            controller: _searchController,
            onChanged: (val) {
              setState(() {
                filteredSurahs = quranState.surahs
                    .where((s) =>
                        s.nameEn.toLowerCase().contains(val.toLowerCase()) ||
                        s.nameAr.contains(val) ||
                        s.number.toString().contains(val))
                    .toList();
              });
            },
            decoration: InputDecoration(
              hintText: t.t("search_surah"),
              prefixIcon: const Icon(Icons.search_rounded),
              filled: true,
              fillColor: isDark ? AppColors.darkCard : Colors.white,
              contentPadding: const EdgeInsets.symmetric(vertical: 0),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16), 
                borderSide: BorderSide.none,
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(16), 
                borderSide: isDark ? BorderSide.none : BorderSide(color: Colors.grey[200]!),
              ),
            ),
          ),
        ),
        Expanded(
          child: quranState.isLoading && quranState.surahs.isEmpty
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: () => ref.read(quranProvider.notifier).fetchSurahs(),
                  child: ListView.builder(
                    itemCount: filteredSurahs.length,
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    itemBuilder: (context, index) {
                      final surah = filteredSurahs[index];
                      return _buildSurahTile(context, surah, isDark, t);
                    },
                  ),
                ),
        ),
      ],
    );
  }

  Widget _buildSurahTile(BuildContext context, Surah surah, bool isDark, AppLocalizations t) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: isDark ? null : Border.all(color: Colors.grey[100]!),
        boxShadow: isDark ? null : [
          BoxShadow(color: Colors.black.withOpacity(0.02), blurRadius: 10, offset: const Offset(0, 4))
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => SurahDetailScreen(surah: surah)),
          );
        },
        leading: Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Text(
            "${surah.number}",
            style: const TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold, fontSize: 16),
          ),
        ),
        title: Text(
          surah.nameEn,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black, 
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(top: 4),
          child: Text(
            "${surah.revelationType ?? ''} • ${surah.ayahCount} ${t.t("ayahs_count")}",
            style: const TextStyle(color: Colors.grey, fontSize: 12),
          ),
        ),
        trailing: Text(
          surah.nameAr,
          style: const TextStyle(
            color: AppColors.primary, 
            fontSize: 20, 
            fontWeight: FontWeight.bold,
            fontFamily: 'Cinzel',
          ),
        ),
      ),
    );
  }
}
