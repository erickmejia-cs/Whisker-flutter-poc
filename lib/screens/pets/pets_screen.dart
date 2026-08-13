import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../models/pet_profile.dart';
import '../../repositories/content_repository.dart';
import '../../widgets/async_value_builder.dart';
import '../../widgets/pill_button.dart';
import '../../widgets/whisker_app_bar.dart';
import 'pet_card.dart';

class PetsScreen extends StatelessWidget {
  const PetsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = context.read<ContentRepository>();

    return Scaffold(
      appBar: const WhiskerAppBar(),
      body: AsyncValueBuilder<List<PetProfile>>(
        load: repository.getPets,
        builder: (context, pets) => ListView(
          padding: const EdgeInsets.all(20),
          children: [
            for (final pet in pets) ...[
              PetCard(pet: pet),
              const SizedBox(height: 16),
            ],
            PillButton(
              label: 'Add a pet',
              icon: Icons.add_circle,
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
