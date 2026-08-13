import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

/// The bell / logo mark / profile app bar shared by all top-level screens.
class WhiskerAppBar extends StatelessWidget implements PreferredSizeWidget {
  const WhiskerAppBar({super.key});

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.notifications_none, color: AppColors.textPrimary),
        onPressed: () {},
      ),
      title: Container(
        width: 36,
        height: 36,
        decoration: BoxDecoration(
          color: AppColors.accent,
          borderRadius: BorderRadius.circular(10),
        ),
        alignment: Alignment.center,
        child: const Text(
          'w',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 20,
          ),
        ),
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.account_circle, color: AppColors.textPrimary),
          onPressed: () {},
        ),
      ],
    );
  }
}
