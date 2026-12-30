import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/shared/widgets/sunrise/headers.dart';

void main() {
  // Arabic and Thai lines are taller than Latin ones, and so is enlarged text:
  // the month's summary overflowed by two pixels.
  testWidgets('a header with a second line grows with its text', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        home: MediaQuery.withClampedTextScaling(
          minScaleFactor: 1.5,
          child: const Scaffold(
            body: Column(
              children: [PushHeader(title: 'December', subtitle: 'Summary')],
            ),
          ),
        ),
      ),
    );
    expect(tester.takeException(), isNull);
  });
}
