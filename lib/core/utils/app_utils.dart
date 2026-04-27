import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart';

class AppUtils {
  static Future<void> openMailApp() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
    );

    try {
      if (await canLaunchUrl(emailLaunchUri)) {
        await launchUrl(emailLaunchUri);
      } else {
        // Fallback for some environments or specific platforms
        final Uri gmailUri = Uri.parse("googlegmail:///");
        if (await canLaunchUrl(gmailUri)) {
          await launchUrl(gmailUri);
        }
      }
    } catch (e) {
      debugPrint("Could not open mail app: $e");
    }
  }
}
