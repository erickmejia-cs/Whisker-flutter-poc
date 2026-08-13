import 'cms_asset.dart';

class BlogPost {
  final String uid;
  final String title;
  final CmsAsset? featuredImage;
  final String? summary;
  final String ctaLabel;
  final String? externalUrl;

  const BlogPost({
    required this.uid,
    required this.title,
    required this.featuredImage,
    this.summary,
    this.ctaLabel = 'Learn more',
    this.externalUrl,
  });

  factory BlogPost.fromJson(Map<String, dynamic> json) {
    return BlogPost(
      uid: json['uid'] as String,
      title: json['title'] as String,
      featuredImage: CmsAsset.fromJsonOrNull(json['featured_image']),
      summary: json['summary'] as String?,
      ctaLabel: (json['cta_label'] as String?) ?? 'Learn more',
      externalUrl: json['external_url'] as String?,
    );
  }
}
