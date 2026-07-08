import 'package:flutter_test/flutter_test.dart';
import 'package:mindlog/app.dart';

void main() {
  testWidgets('MindLog app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const MindLogApp());
    await tester.pump();
  });
}