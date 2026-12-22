// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:milton_elevator/data/catalogue_repository.dart';
import 'package:milton_elevator/main.dart';

void main() {
  test('Catalogue repository exposes an immutable catalogue', () {
    const repository = StaticCatalogueRepository();
    final items = repository.getItems();

    expect(items, isNotEmpty);
    expect(items.first.title, 'Capsule Elevator');
    expect(() => items.clear(), throwsUnsupportedError);
  });

  testWidgets('Catalogue app loads', (WidgetTester tester) async {
    await tester.pumpWidget(const MiltonElevatorApp());
    expect(find.text('MILTON'), findsOneWidget);
    expect(find.text('Elevators for every space'), findsOneWidget);
  });
}
