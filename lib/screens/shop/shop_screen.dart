import 'package:flutter/material.dart';

import '../../core/theme/app_theme.dart';
import '../../widgets/whisker_app_bar.dart';

/// Not part of the three screens being recreated for this POC — kept as a
/// simple placeholder so the bottom navigation matches the real app.
class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const WhiskerAppBar(),
      body: const Center(
        child: Text(
          'Coming soon',
          style: TextStyle(color: AppColors.textSecondary, fontSize: 16),
        ),
      ),
    );
  }
}
