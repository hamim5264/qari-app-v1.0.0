import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:qari/core/localization/locale_provider.dart';

class LanguageSelector extends ConsumerWidget {
  const LanguageSelector({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(localeProvider);

    return GestureDetector(
      onTap: () => _showLanguageSheet(context, ref),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: Colors.black.withOpacity(0.3),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            const Icon(Icons.language, size: 16, color: Colors.white),
            const SizedBox(width: 6),
            Text(
              _getLanguageName(locale.languageCode),
              style: const TextStyle(color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  void _showLanguageSheet(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final languages = {
      "en": "English",
      "ar": "العربية",
      "fr": "Français",
      "es": "Español",
      "ur": "Urdu",
      "zh": "Mandarin",
      "tr": "Türkçe",
      "ru": "Русский",
      "it": "Italiano",
      "pt": "Português",
      "de": "Deutsch",
    };

    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? Colors.black : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) {
        return SafeArea(
          child: ListView(
            children: languages.entries.map((entry) {
              return ListTile(
                title: Text(
                  entry.value,
                  style: TextStyle(color: isDark ? Colors.white : Colors.black),
                ),
                onTap: () {
                  ref.read(localeProvider.notifier).state = Locale(entry.key);

                  Navigator.pop(context);
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

  String _getLanguageName(String code) {
    switch (code) {
      case 'ar':
        return 'العربية';
      case 'fr':
        return 'Français';
      case 'es':
        return 'Español';
      case 'ur':
        return 'Urdu';
      case 'zh':
        return 'Mandarin';
      case 'tr':
        return 'Türkçe';
      case 'ru':
        return 'Русский';
      case 'it':
        return 'Italiano';
      case 'pt':
        return 'Português';
      case 'de':
        return 'Deutsch';
      default:
        return 'English';
    }
  }
}
