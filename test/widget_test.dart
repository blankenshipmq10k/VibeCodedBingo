import 'package:flutter_test/flutter_test.dart';
import 'package:bingo_exe/app/bingo_exe_app.dart';

void main() {
  testWidgets('App launches and shows title', (WidgetTester tester) async {
    await tester.pumpWidget(const BingoExeApp());
    expect(find.text('Bingo.exe'), findsOneWidget);
  });
}
