import 'package:url_launcher/url_launcher.dart';

/// Centralized helper for external contact, social, phone, and map URL launches.
class ExternalLinksService {
  static const String supportPhone = '+923111101421';
  static const String whatsappPhone = '923261980849';
  static const String instagramUsername = 'scholarshiphiveedutancy';
  static const String facebookUsername = 'AbdulWahabTBO';

  static Future<bool> openUrl(String url) async {
    try {
      return await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
    } catch (_) {
      return false;
    }
  }

  static Future<bool> callPhone([String phone = supportPhone]) async {
    final uri = Uri.parse('tel:$phone');
    try {
      if (await canLaunchUrl(uri)) {
        return await launchUrl(uri);
      }
      return await launchUrl(uri, mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }

  static Future<bool> openAppOrWeb({
    required String appUrl,
    required String webUrl,
  }) async {
    try {
      final openedApp = await launchUrl(
        Uri.parse(appUrl),
        mode: LaunchMode.externalApplication,
      );
      if (openedApp) return true;
    } catch (_) {}

    return openUrl(webUrl);
  }

  static Future<bool> openWhatsApp({
    String phone = whatsappPhone,
    required String message,
  }) {
    final encoded = Uri.encodeComponent(message);
    return openAppOrWeb(
      appUrl: 'whatsapp://send?phone=$phone&text=$encoded',
      webUrl: 'https://wa.me/$phone?text=$encoded',
    );
  }

  static Future<bool> openInstagram([String username = instagramUsername]) {
    return openAppOrWeb(
      appUrl: 'instagram://user?username=$username',
      webUrl: 'https://www.instagram.com/$username/',
    );
  }

  static Future<bool> openFacebook([String pageUsername = facebookUsername]) {
    return openAppOrWeb(
      appUrl: 'fb://facewebmodal/f?href=https://www.facebook.com/$pageUsername/',
      webUrl: 'https://www.facebook.com/$pageUsername/',
    );
  }

  static Future<bool> openMapsQuery(String query) {
    final encoded = Uri.encodeComponent(query);
    return openUrl('https://www.google.com/maps/search/?api=1&query=$encoded');
  }
}
