
import 'package:flutter_test/flutter_test.dart';
import 'package:gottes_wort/main.dart';

void main() {
  testWidgets('GOTTES WORT Startbildschirm', (WidgetTester tester) async {
    await tester.pumpWidget(const GottesWortApp());

    expect(find.text('GOTTES WORT'), findsOneWidget);
    expect(find.text('LOS GEHT\'S'), findsOneWidget);
  });
}
