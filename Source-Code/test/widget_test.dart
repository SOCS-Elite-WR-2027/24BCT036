import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:playgroundlens/app.dart';

void main() {
  testWidgets('PlaygroundLens skeleton renders navigation shell', (tester) async {
    await tester.pumpWidget(const PlaygroundApp());
    expect(find.text('PlaygroundLens'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
  });
}
