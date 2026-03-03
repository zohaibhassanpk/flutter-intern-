import '../../constants/app_assets.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';

class AppLogoWidget extends StatelessWidget {
  const AppLogoWidget({super.key, this.height = 165, this.width = 165});
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: kIsWeb ? _webImage(AppAssets.logoUrl) : _mobileImage(AppAssets.logoUrl),
    );
  }

  Widget _webImage(String url) => Image.network(
        url,
        width: width,
        height: height,
        fit: BoxFit.contain,
        loadingBuilder: (_, child, progress) => progress == null
            ? child
            : const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        errorBuilder: (_, __, ___) =>
            Icon(Icons.image_outlined, size: width * 0.5, color: Colors.grey),
      );

  Widget _mobileImage(String url) => CachedNetworkImage(
        imageUrl: url,
        width: width,
        height: height,
        fit: BoxFit.contain,
        httpHeaders: const {
          'User-Agent': 'Mozilla/5.0',
          'Referer': 'https://imgbin.com/',
        },
        placeholder: (_, __) =>
            const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        errorWidget: (_, __, ___) =>
            Icon(Icons.image_outlined, size: width * 0.5, color: Colors.grey),
      );
}

class AppLogoWhiteWidget extends StatelessWidget {
  const AppLogoWhiteWidget({super.key, this.height = 165, this.width = 165});
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 20,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: kIsWeb
          ? _webImage(AppAssets.logoWhiteUrl)
          : _mobileImage(AppAssets.logoWhiteUrl),
    );
  }

  Widget _webImage(String url) => Image.network(
        url,
        width: width,
        height: height,
        fit: BoxFit.contain,
        loadingBuilder: (_, child, progress) => progress == null
            ? child
            : const Center(
                child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white)),
        errorBuilder: (_, __, ___) =>
            Icon(Icons.image_outlined, size: width * 0.5, color: Colors.white54),
      );

  Widget _mobileImage(String url) => CachedNetworkImage(
        imageUrl: url,
        width: width,
        height: height,
        fit: BoxFit.contain,
        httpHeaders: const {
          'User-Agent': 'Mozilla/5.0',
          'Referer': 'https://imgbin.com/',
        },
        placeholder: (_, __) => const Center(
          child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
        ),
        errorWidget: (_, __, ___) =>
            Icon(Icons.image_outlined, size: width * 0.5, color: Colors.white54),
      );
}
