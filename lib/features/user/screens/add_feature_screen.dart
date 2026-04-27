import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/localization/app_localizations.dart';
import '../service/user_service.dart';
import '../../../core/utils/snackbar_utils.dart';

class AddFeatureScreen extends ConsumerStatefulWidget {
  const AddFeatureScreen({super.key});

  @override
  ConsumerState<AddFeatureScreen> createState() => _AddFeatureScreenState();
}

class _AddFeatureScreenState extends ConsumerState<AddFeatureScreen> {
  final titleCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  String selectedCategory = 'Reading';
  bool isLoading = false;

  final categories = [
    {"label": "Reading", "icon": Icons.menu_book},
    {"label": "Audio", "icon": Icons.headset},
    {"label": "Learning", "icon": Icons.school},
    {"label": "Interface", "icon": Icons.dashboard},
    {"label": "Progress", "icon": Icons.bar_chart},
    {"label": "Other", "icon": Icons.more_horiz},
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final t = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBackground : AppColors.lightBackground,
      appBar: AppBar(
        title: Text(
          t.t("add_features"),
          style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: isDark ? Colors.white : Colors.black, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildInfoBox(isDark, t),
            const SizedBox(height: 32),
            Text(t.t("select_category"), style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 16),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1,
              ),
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final cat = categories[index];
                final isSelected = selectedCategory == cat["label"];
                return GestureDetector(
                  onTap: () => setState(() => selectedCategory = cat["label"] as String),
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected ? AppColors.primary : (isDark ? AppColors.darkCard : Colors.white),
                      borderRadius: BorderRadius.circular(16),
                      border: isSelected ? null : Border.all(color: isDark ? Colors.transparent : Colors.grey[200]!),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(cat["icon"] as IconData, color: isSelected ? Colors.white : AppColors.primary, size: 28),
                        const SizedBox(height: 8),
                        Text(
                          cat["label"] as String,
                          style: TextStyle(
                            color: isSelected ? Colors.white : (isDark ? Colors.white70 : Colors.black87),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 32),
            Text(t.t("describe_feature"), style: TextStyle(color: isDark ? Colors.white : Colors.black, fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 12),
            TextField(
              controller: titleCtrl,
              decoration: InputDecoration(
                hintText: t.t("feature_title"),
                hintStyle: TextStyle(color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
                fillColor: isDark ? AppColors.darkCard : Colors.white,
                filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descCtrl,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: t.t("feature_desc_hint"),
                hintStyle: TextStyle(color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary),
                fillColor: isDark ? AppColors.darkCard : Colors.white,
                filled: true,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
              ),
              style: TextStyle(color: isDark ? Colors.white : Colors.black),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: isLoading 
                  ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                  : Text(t.t("submit_request"), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoBox(bool isDark, AppLocalizations t) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isDark ? null : Border.all(color: Colors.grey[200]!),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_outline, color: AppColors.secondary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              t.t("motivation_desc"), // Using an existing descriptive key as fallback if needed, but better to keep it custom if translations added
              style: const TextStyle(color: AppColors.darkTextSecondary, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _submit() async {
    if (titleCtrl.text.isEmpty || descCtrl.text.isEmpty) {
      SnackbarUtils.showError(context, "Please fill all fields");
      return;
    }

    setState(() => isLoading = true);
    try {
      await ref.read(userServiceProvider).submitFeatureRequest(
        "[$selectedCategory] ${titleCtrl.text}", 
        descCtrl.text
      );
      SnackbarUtils.showSuccess(context, "Thank you! Your request has been submitted.");
      Navigator.pop(context);
    } catch (e) {
      SnackbarUtils.showError(context, "Failed to submit request: ${e.toString()}");
    } finally {
      setState(() => isLoading = false);
    }
  }
}
