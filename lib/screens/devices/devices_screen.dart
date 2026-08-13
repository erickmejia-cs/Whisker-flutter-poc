import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_theme.dart';
import '../../models/device.dart';
import '../../repositories/content_repository.dart';
import '../../widgets/async_value_builder.dart';
import '../../widgets/whisker_app_bar.dart';

class DevicesScreen extends StatelessWidget {
  const DevicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final repository = context.read<ContentRepository>();

    return Scaffold(
      appBar: const WhiskerAppBar(),
      body: AsyncValueBuilder<List<Device>>(
        load: repository.getDevices,
        builder: (context, devices) => Padding(
          padding: const EdgeInsets.all(20),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: ColoredBox(
              color: AppColors.surface,
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: devices.length,
                separatorBuilder: (context, index) =>
                    const Divider(height: 1, color: AppColors.divider),
                itemBuilder: (context, index) => _DeviceTile(device: devices[index]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _DeviceTile extends StatelessWidget {
  const _DeviceTile({required this.device});

  final Device device;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      leading: SizedBox(
        width: 44,
        height: 44,
        child: device.icon == null
            ? const Icon(Icons.devices_other, color: AppColors.textSecondary)
            : ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: CachedNetworkImage(
                  imageUrl: device.icon!.deliveryUrl(width: 88, height: 88),
                  fit: BoxFit.contain,
                ),
              ),
      ),
      title: Text(
        device.title,
        style: const TextStyle(
          color: AppColors.textPrimary,
          fontSize: 17,
          fontWeight: FontWeight.w600,
        ),
      ),
      trailing: const Icon(Icons.arrow_forward, color: AppColors.accent),
      onTap: () {},
    );
  }
}
