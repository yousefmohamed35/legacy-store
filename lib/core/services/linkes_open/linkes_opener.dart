import 'package:url_launcher/url_launcher.dart';

import '../../data/enums/enums.dart';

class LinkOpener {
  static Future<void> open({
    required SocialPlatform platform,
    required String url,
  }) async {
    final uri = Uri.parse(url);

    final mode = _getLaunchMode(platform);

    if (!await launchUrl(uri, mode: mode)) {
      throw Exception('Could not launch $url');
    }
  }

  static LaunchMode _getLaunchMode(SocialPlatform platform) {
    switch (platform) {
      case SocialPlatform.website:
        return LaunchMode.inAppWebView;

      case SocialPlatform.youtube:
      case SocialPlatform.facebook:
      case SocialPlatform.twitter:
      case SocialPlatform.instagram:
        return LaunchMode.externalApplication;
    }
  }
}
