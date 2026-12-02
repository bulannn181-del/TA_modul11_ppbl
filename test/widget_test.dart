import 'package:flutter_test/flutter_test.dart';
import 'package:smart_report/main.dart';

void main() {
  testWidgets('SmartReport app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const SmartReportApp());

    expect(find.text('SmartReport'), findsOneWidget);
  });
}
