import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/theme/app_theme.dart';
import '../../models/blog_post.dart';
import '../../widgets/pill_button.dart';

class BlogCard extends StatelessWidget {
  const BlogCard({super.key, required this.blog});

  final BlogPost blog;

  Future<void> _openExternalUrl() async {
    final url = blog.externalUrl;
    if (url == null || url.isEmpty) return;
    final uri = Uri.tryParse(url);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        color: AppColors.surface,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (blog.featuredImage != null)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: CachedNetworkImage(
                  imageUrl: blog.featuredImage!.deliveryUrl(width: 800),
                  fit: BoxFit.cover,
                  placeholder: (context, url) => const ColoredBox(color: AppColors.surfaceVariant),
                  errorWidget: (context, url, error) => const ColoredBox(color: AppColors.surfaceVariant),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    blog.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  PillButton(
                    label: blog.ctaLabel,
                    filled: true,
                    onTap: _openExternalUrl,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
