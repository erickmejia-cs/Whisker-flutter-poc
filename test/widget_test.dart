import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:whisker_poc/core/theme/app_theme.dart';
import 'package:whisker_poc/repositories/content_repository.dart';
import 'package:whisker_poc/screens/root_shell.dart';
import 'package:provider/provider.dart';

void main() {
  testWidgets('bottom navigation has the four expected tabs', (tester) async {
    await tester.pumpWidget(
      Provider<ContentRepository>(
        create: (_) => ContentRepository(),
        child: MaterialApp(theme: AppTheme.dark, home: const RootShell()),
      ),
    );

    // Don't await the pending Contentstack network calls triggered by the
    // screens' FutureBuilders — this test only checks static chrome.
    await tester.pump();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Devices'), findsOneWidget);
    expect(find.text('Pets'), findsOneWidget);
    expect(find.text('Shop'), findsOneWidget);
  });
}
