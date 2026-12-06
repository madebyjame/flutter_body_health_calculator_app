import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:flutter_body_health_calculator_app/views/bmi_ui.dart';

void main() {
  testWidgets('BMI shows red SnackBar when inputs are empty',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: BmiUi()));

    await tester.tap(find.text('คำนวณ BMI'));
    await tester.pump();

    expect(find.byType(SnackBar), findsOneWidget);
  });

  testWidgets('BMI calculates and resets', (WidgetTester tester) async {
    await tester.pumpWidget(const MaterialApp(home: BmiUi()));

    await tester.enterText(find.byType(TextField).at(0), '60');
    await tester.enterText(find.byType(TextField).at(1), '170');
    await tester.tap(find.text('คำนวณ BMI'));
    await tester.pump();

    expect(find.text('20.76'), findsOneWidget);
    expect(find.text('น้ำหนักสมส่วน'), findsOneWidget);

    await tester.ensureVisible(find.text('ล้างข้อมูล'));
    await tester.tap(find.text('ล้างข้อมูล'));
    await tester.pump();

    expect(find.text('0.00'), findsOneWidget);
  });
}
