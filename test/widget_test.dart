import 'package:flutter_test/flutter_test.dart';
import 'package:capstone_app/main.dart';

void main() {
  testWidgets('App launches and shows login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const CapstoneApp());
    await tester.pump();

    expect(find.text('Capstone App'), findsWidgets);
    expect(find.text('Login'), findsWidgets);
  });
}
