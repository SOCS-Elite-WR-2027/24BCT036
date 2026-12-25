import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:playgroundlens/app.dart';
import 'package:playgroundlens/state/app_controller.dart';

void main() {
  testWidgets('dashboard renders KPIs, urgent alerts and 4-tab navigation',
      (tester) async {
    final controller = AppController();
    await tester.pumpWidget(PlaygroundApp(controller: controller));
    await tester.pumpAndSettle();

    expect(find.text('PlaygroundLens'), findsOneWidget);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('Safety at a glance'), findsOneWidget);
    expect(find.text('Urgent repair alerts'), findsOneWidget);
    expect(find.text('Replace frayed right swing chain'), findsOneWidget);
    expect(find.text('Open repairs'), findsOneWidget);

    await tester.tap(find.text('History'));
    await tester.pumpAndSettle();
    expect(controller.tabIndex, 3);
  });

  testWidgets('theme toggle switches to dark mode', (tester) async {
    final controller = AppController();
    await tester.pumpWidget(PlaygroundApp(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Switch to dark theme'));
    await tester.pumpAndSettle();

    expect(controller.themePreference.name, 'dark');
    expect(find.byTooltip('Switch to light theme'), findsOneWidget);
  });
}
