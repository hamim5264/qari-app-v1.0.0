import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import 'surah_list_screen.dart';

class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(t.t("library"), style: const TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          indicatorColor: AppColors.primary,
          labelColor: AppColors.primary,
          unselectedLabelColor: Colors.grey,
          tabs: [
            Tab(text: t.t("chapters") ?? "Chapters"),
            Tab(text: t.t("parts") ?? "Parts"),
            Tab(text: t.t("books") ?? "Books"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          const SurahListScreen(),
          const Center(child: Text("Juz/Parts coming soon")),
          _buildBooksGrid(isDark, t),
        ],
      ),
    );
  }

  Widget _buildBooksGrid(bool isDark, AppLocalizations t) {
    final dummyBooks = [
      {"title": "The Miracle of the Quran", "author": "Sheikh Yusuf", "image": "assets/images/others/background.jpg"},
      {"title": "Prophetic Traditions", "author": "Imam Nawawi", "image": "assets/images/others/onboarding_background.jpg"},
      {"title": "Stories of the Prophets", "author": "Ibn Kathir", "image": "assets/images/others/background.jpg"},
      {"title": "The Spirit of Islam", "author": "Abul Ala Maududi", "image": "assets/images/others/onboarding_background.jpg"},
    ];

    return GridView.builder(
      padding: const EdgeInsets.all(20),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 20,
        childAspectRatio: 0.65,
      ),
      itemCount: dummyBooks.length,
      itemBuilder: (context, index) {
        final book = dummyBooks[index];
        return _buildBookItem(book, isDark);
      },
    );
  }

  Widget _buildBookItem(Map<String, String> book, bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Image.asset(book["image"]!, fit: BoxFit.cover, width: double.infinity),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          book["title"]!,
          style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 14),
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          book["author"]!,
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
      ],
    );
  }
}
