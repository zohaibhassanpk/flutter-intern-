import 'package:flutter/foundation.dart';

class AppAssets {
  static const String _imagePath = 'assets/images/';

  // Local asset fallback
  static const String logo = '${_imagePath}app_name_logo.png';

  // Original image URL
  static const String _logoOriginalUrl =
      'https://www.logologo.com/logos/abstract-isometric-logo-design-free-logo.jpg';

  // On web use a CORS proxy; on mobile use the direct URL
  static String get logoUrl => kIsWeb
      ? 'https://images.weserv.nl/?url=${Uri.encodeComponent(_logoOriginalUrl)}'
      : _logoOriginalUrl;

  static String get logoWhiteUrl => logoUrl;
}