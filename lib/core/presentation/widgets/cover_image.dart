import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class CoverImage extends StatelessWidget {
  const new({super.key, this.heroTag, this.imageUrl, this.highResImageUrl});
  final String? heroTag;
  final String? imageUrl;
  final String? highResImageUrl;

  @override
  Widget build(BuildContext context) {
    Widget cover = AspectRatio(
      aspectRatio: 2 / 3,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: _CoverContent(
          imageUrl: imageUrl,
          highResImageUrl: highResImageUrl,
        ),
      ),
    );

    if (heroTag != null) {
      cover = Hero(tag: heroTag!, child: cover);
    }
    return cover;
  }
}

class _CoverContent extends StatelessWidget {
  const new({this.imageUrl, this.highResImageUrl});
  final String? imageUrl;
  final String? highResImageUrl;

  @override
  Widget build(BuildContext context) {
    if (imageUrl == null) {
      return const _CoverPlaceholder();
    }

    if (kIsWeb) {
      return Image.network(
        highResImageUrl ?? imageUrl!,
        fit: BoxFit.cover,
        webHtmlElementStrategy: WebHtmlElementStrategy.prefer,
        loadingBuilder: (context, child, loadingProgress) {
          if (loadingProgress == null) return child;
          return const _CoverPlaceholder(isLoading: true);
        },
        errorBuilder: (_, __, ___) => const _CoverPlaceholder(),
      );
    }

    final baseImage = CachedNetworkImage(
      imageUrl: imageUrl!,
      fit: BoxFit.cover,
      memCacheWidth: 400,
      fadeInDuration: Duration.zero,
      placeholder: (_, __) => const _CoverPlaceholder(isLoading: true),
      errorWidget: (_, __, ___) => const _CoverPlaceholder(),
    );

    if (highResImageUrl == null || highResImageUrl == imageUrl) {
      return baseImage;
    }

    return Stack(
      fit: StackFit.expand,
      children: [
        baseImage,
        CachedNetworkImage(
          imageUrl: highResImageUrl!,
          fit: BoxFit.cover,
          fadeInDuration: const Duration(milliseconds: 250),
          errorWidget: (context, url, error) => const SizedBox.shrink(),
        ),
      ],
    );
  }
}

class _CoverPlaceholder extends StatelessWidget {
  const new({this.isLoading = false});

  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Container(
      width: double.infinity,
      height: double.infinity,
      color: colorScheme.surfaceContainerHighest,
      alignment: Alignment.center,
      child: isLoading
          ? SizedBox(
              width: 20,
              height: 20,
              child: CircularProgressIndicator(
                strokeWidth: 2,
                color: colorScheme.primary,
              ),
            )
          : Icon(
              Icons.menu_book_rounded,
              size: 32,
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
            ),
    );
  }
}
