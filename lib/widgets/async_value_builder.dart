import 'package:flutter/material.dart';

import '../core/theme/app_theme.dart';

/// Shared loading/error/data handling for the three screens that each fetch
/// their own content from Contentstack.
class AsyncValueBuilder<T> extends StatefulWidget {
  const AsyncValueBuilder({
    super.key,
    required this.load,
    required this.builder,
  });

  final Future<T> Function() load;
  final Widget Function(BuildContext context, T data) builder;

  @override
  State<AsyncValueBuilder<T>> createState() => _AsyncValueBuilderState<T>();
}

class _AsyncValueBuilderState<T> extends State<AsyncValueBuilder<T>> {
  late Future<T> _future;

  @override
  void initState() {
    super.initState();
    _future = widget.load();
  }

  void _retry() {
    setState(() => _future = widget.load());
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<T>(
      future: _future,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Center(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: CircularProgressIndicator(color: AppColors.accent),
            ),
          );
        }
        if (snapshot.hasError) {
          return Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.cloud_off, color: AppColors.textSecondary, size: 40),
                  const SizedBox(height: 12),
                  const Text(
                    'Couldn\'t load content from Contentstack.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 16),
                  OutlinedButton(onPressed: _retry, child: const Text('Retry')),
                ],
              ),
            ),
          );
        }
        return widget.builder(context, snapshot.data as T);
      },
    );
  }
}
