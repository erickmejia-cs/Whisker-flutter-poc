import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'repositories/content_repository.dart';
import 'screens/root_shell.dart';

Future<void> main() async {
  await dotenv.load(fileName: '.env');
  runApp(const WhiskerPocApp());
}

class WhiskerPocApp extends StatelessWidget {
  const WhiskerPocApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Provider<ContentRepository>(
      create: (_) => ContentRepository(),
      child: MaterialApp(
        title: 'Whisker POC',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.dark,
        home: const RootShell(),
      ),
    );
  }
}
