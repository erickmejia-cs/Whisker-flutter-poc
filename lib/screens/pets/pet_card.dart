import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../models/pet_profile.dart';

class PetCard extends StatelessWidget {
  const PetCard({super.key, required this.pet});

  final PetProfile pet;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(16),
      child: Container(
        color: AppColors.surface,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (pet.photo != null)
              AspectRatio(
                aspectRatio: 16 / 9,
                child: CachedNetworkImage(
                  imageUrl: pet.photo!.deliveryUrl(width: 800),
                  fit: BoxFit.cover,
                  placeholder: (context, url) => const ColoredBox(color: AppColors.surfaceVariant),
                  errorWidget: (context, url, error) => const ColoredBox(color: AppColors.surfaceVariant),
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        pet.name,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      if (pet.zodiacGlyph != null) ...[
                        const SizedBox(width: 8),
                        CircleAvatar(
                          radius: 12,
                          backgroundColor: AppColors.accent.withValues(alpha: 0.25),
                          child: Text(
                            pet.zodiacGlyph!,
                            style: const TextStyle(color: AppColors.accent, fontSize: 14),
                          ),
                        ),
                      ],
                      const Spacer(),
                      const Icon(Icons.more_horiz, color: AppColors.textSecondary),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    pet.subtitle,
                    style: const TextStyle(color: AppColors.textSecondary, fontSize: 14),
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
