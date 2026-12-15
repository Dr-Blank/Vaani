import 'package:logging/logging.dart';
import 'package:url_launcher/url_launcher.dart';

final _logger = Logger('utils');

Future<void> handleLaunchUrl(Uri url) async {
  if (!await launchUrl(
    url,
    mode: LaunchMode.platformDefault,
    webOnlyWindowName: '_blank',
  )) {
    _logger.warning('Could not launch $url');
  }
}
