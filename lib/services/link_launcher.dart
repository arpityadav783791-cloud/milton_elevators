import 'package:url_launcher/url_launcher.dart' as url_launcher;

abstract interface class LinkLauncher {
  Future<bool> launch(String url);
}

class UrlLinkLauncher implements LinkLauncher {
  const UrlLinkLauncher();

  @override
  Future<bool> launch(String url) async {
    final uri = Uri.parse(url);
    if (!await url_launcher.canLaunchUrl(uri)) {
      return false;
    }
    return url_launcher.launchUrl(uri);
  }
}
