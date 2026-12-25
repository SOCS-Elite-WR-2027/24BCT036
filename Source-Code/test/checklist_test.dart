import 'package:flutter_test/flutter_test.dart';
import 'package:playgroundlens/app.dart';
import 'package:playgroundlens/state/app_controller.dart';

void main() {
  testWidgets('checklist renders structured checks, notes and saves inspection',
      (tester) async {
    final controller = AppController();
    await tester.pumpWidget(PlaygroundApp(controller: controller));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Inspect'));
    await tester.pumpAndSettle();

    expect(find.text('Equipment inspection'), findsOneWidget);
    expect(find.text('Select equipment'), findsOneWidget);
    expect(
      find.text('Chains, ropes and shackles show no fraying'),
      findsOneWidget,
    );
    expect(find.text('Save inspection'), findsOneWidget);

    final before = controller.inspections.length;
    await tester.ensureVisible(find.text('Save inspection'));
    await tester.tap(find.text('Save inspection'));
    await tester.pumpAndSettle();

    expect(controller.inspections, hasLength(before + 1));
    expect(controller.sortedInspections.first.overallRating.name, 'unsafe');
  });
}
