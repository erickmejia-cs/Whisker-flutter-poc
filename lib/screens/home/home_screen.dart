import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../models/home_page.dart';
import '../../repositories/content_repository.dart';
import '../../widgets/async_value_builder.dart';
import '../../widgets/pill_button.dart';
import '../../widgets/section_header.dart';
import '../../widgets/whisker_app_bar.dart';
import 'blog_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onNavigateToTab});

  final ValueChanged<int> onNavigateToTab;

  @override
  Widget build(BuildContext context) {
    final repository = context.read<ContentRepository>();

    return Scaffold(
      appBar: const WhiskerAppBar(),
      body: AsyncValueBuilder<HomePageContent>(
        load: repository.getHomePage,
        builder: (context, home) => ListView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
          children: [
            const _HeroBranding(),
            const SizedBox(height: 32),
            SectionHeader(title: home.devicesSectionTitle),
            const SizedBox(height: 16),
            PillButton(
              label: home.devicesCtaLabel,
              icon: Icons.add_circle,
              onTap: () => onNavigateToTab(1),
            ),
            const SizedBox(height: 32),
            SectionHeader(title: home.petsSectionTitle),
            const SizedBox(height: 16),
            PillButton(
              label: home.petsCtaLabel,
              icon: Icons.add_circle,
              onTap: () => onNavigateToTab(2),
            ),
            const SizedBox(height: 32),
            SectionHeader(title: home.blogsSectionTitle),
            const SizedBox(height: 16),
            for (final blog in home.featuredBlogs) ...[
              BlogCard(blog: blog),
              const SizedBox(height: 16),
            ],
            if (home.featuredBlogs.isEmpty)
              const Text(
                'No blog posts published yet.',
                style: TextStyle(color: AppColors.textSecondary),
              ),
          ],
        ),
      ),
    );
  }
}

class _HeroBranding extends StatelessWidget {
  const _HeroBranding();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 88,
          height: 88,
          decoration: BoxDecoration(
            color: AppColors.accent,
            borderRadius: BorderRadius.circular(24),
          ),
          alignment: Alignment.center,
          child: const Text(
            'w',
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w900,
              fontSize: 44,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'whisker',
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 32,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }
}
