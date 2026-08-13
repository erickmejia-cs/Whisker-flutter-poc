import 'blog_post.dart';

/// Singleton entry driving CMS-editable copy on the Home screen.
class HomePageContent {
  final String devicesSectionTitle;
  final String devicesCtaLabel;
  final String petsSectionTitle;
  final String petsCtaLabel;
  final String blogsSectionTitle;
  final List<BlogPost> featuredBlogs;

  const HomePageContent({
    required this.devicesSectionTitle,
    required this.devicesCtaLabel,
    required this.petsSectionTitle,
    required this.petsCtaLabel,
    required this.blogsSectionTitle,
    required this.featuredBlogs,
  });

  factory HomePageContent.fromJson(Map<String, dynamic> json) {
    final blogs = (json['featured_blogs'] as List<dynamic>? ?? [])
        .whereType<Map<String, dynamic>>()
        .map(BlogPost.fromJson)
        .toList();
    return HomePageContent(
      devicesSectionTitle: json['devices_section_title'] as String? ?? 'Devices',
      devicesCtaLabel: json['devices_cta_label'] as String? ?? 'Add a Device',
      petsSectionTitle: json['pets_section_title'] as String? ?? 'Pets',
      petsCtaLabel: json['pets_cta_label'] as String? ?? 'Create a Pet Profile',
      blogsSectionTitle: json['blogs_section_title'] as String? ?? 'Blogs',
      featuredBlogs: blogs,
    );
  }
}
