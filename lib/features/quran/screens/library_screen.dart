import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';

class LibraryScreen extends ConsumerStatefulWidget {
  const LibraryScreen({super.key});

  @override
  ConsumerState<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends ConsumerState<LibraryScreen> {
  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF121212) : AppColors.lightBackground,
      appBar: AppBar(
        title: Text("My Library", style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 24)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20.0),
            child: CircleAvatar(
              radius: 16,
              backgroundImage: const AssetImage('assets/images/others/onboarding_background.jpg'), // Dummy profile pic
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Column(
          children: [
            const SizedBox(height: 16),
            TextField(
              decoration: InputDecoration(
                hintText: "Search Book...",
                hintStyle: TextStyle(color: Colors.grey[500]),
                prefixIcon: const Icon(Icons.search, color: Colors.grey),
                suffixIcon: const Icon(Icons.mic, color: Colors.grey),
                filled: true,
                fillColor: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: _buildBooksGrid(isDark),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBooksGrid(bool isDark) {
    final dummyBooks = [
      {
        "title": "The Noble Quran: Meaning With Explanatory...",
        "image": "assets/images/others/background.jpg",
        "readTime": "12m",
      },
      {
        "title": "Stories That Aisha (ra) Narrated About The Prophet",
        "image": "assets/images/others/onboarding_background.jpg",
        "readTime": "36m",
      },
      {
        "title": "Tafsir Al-Tabari: The Methodology Of Quranic Interpretation",
        "image": "assets/images/others/background.jpg",
        "readTime": "12m",
      },
      {
        "title": "The Sealed Nectar: Biography Of The Noble Prophet",
        "image": "assets/images/others/onboarding_background.jpg",
        "readTime": "36m",
      },
      {
        "title": "The Miracles Of The Quran",
        "image": "assets/images/others/background.jpg",
        "readTime": "12m",
      },
      {
        "title": "The Spiritual Cure",
        "image": "assets/images/others/onboarding_background.jpg",
        "readTime": "36m",
      },
    ];

    return GridView.builder(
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

  Widget _buildBookItem(Map<String, dynamic> book, bool isDark) {
    return Container(
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.grey[100],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white12 : Colors.black12),
      ),
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 6,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(book["image"] as String, fit: BoxFit.cover, width: double.infinity),
            ),
          ),
          const SizedBox(height: 12),
          Expanded(
            flex: 3,
            child: Text(
              book["title"] as String,
              style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 11),
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primary.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text("Read", style: TextStyle(color: AppColors.primary, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
              Row(
                children: [
                  const Icon(Icons.access_time, size: 12, color: Colors.grey),
                  const SizedBox(width: 4),
                  Text(
                    book["readTime"] as String,
                    style: const TextStyle(color: Colors.grey, fontSize: 10),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}
