import 'package:flutter_test/flutter_test.dart';
import 'package:school_lab_manager/main.dart';

void main() {
  testWidgets('School Lab Manager app loads with its title', (tester) async {
    await tester.pumpWidget(const SchoolLabManagerApp());
    expect(find.text('School Lab Manager'), findsWidgets);
  });
}
