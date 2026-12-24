import 'package:flutter_test/flutter_test.dart';
import 'package:agrova_farming_traditions/main.dart';

void main() {
  testWidgets('Agrova app renders home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const AgrovaApp());
    expect(find.text('Agrova'), findsOneWidget);
    expect(find.text('Farming Traditions'), findsOneWidget);
    expect(find.text('Explore'), findsOneWidget);
  });
}
