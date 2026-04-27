import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../state/quran_state.dart';
import '../models/recitation_model.dart';

class RecitersScreen extends ConsumerStatefulWidget {
  const RecitersScreen({super.key});

  @override
  ConsumerState<RecitersScreen> createState() => _RecitersScreenState();
}

class _RecitersScreenState extends ConsumerState<RecitersScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => ref.read(quranProvider.notifier).fetchReciters());
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(quranProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: const Text("Reciters", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: isDark ? Colors.white : Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: state.isLoading && state.reciters.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: state.reciters.length,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              itemBuilder: (context, index) {
                final reciter = state.reciters[index];
                return _buildReciterTile(reciter, isDark);
              },
            ),
    );
  }

  Widget _buildReciterTile(Reciter reciter, bool isDark) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? Colors.white10 : Colors.grey[200]!,
        ),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: CircleAvatar(
          backgroundColor: AppColors.primary.withOpacity(0.1),
          child: const Icon(Icons.person, color: AppColors.primary),
        ),
        title: Text(
          reciter.name,
          style: TextStyle(
            color: isDark ? Colors.white : Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          "${reciter.style} • ${reciter.language}",
          style: const TextStyle(color: Colors.grey, fontSize: 12),
        ),
        trailing: reciter.isLocked
            ? const Icon(Icons.lock_outline, color: AppColors.secondary, size: 20)
            : const Icon(Icons.check_circle_outline, color: AppColors.primary, size: 20),
        onTap: () {
          if (reciter.isLocked) {
            // Show premium snackbar
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("This reciter is a premium feature")),
            );
          } else {
            // Select reciter and pop
            Navigator.pop(context, reciter);
          }
        },
      ),
    );
  }
}
