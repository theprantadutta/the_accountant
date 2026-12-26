import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/core/themes/app_theme.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:the_accountant/shared/widgets/sunrise/hold_to_confirm_button.dart';

void main() {
  var confirmed = 0;

  Future<void> pump(WidgetTester tester, {bool still = false}) async {
    confirmed = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.lightTheme,
        localizationsDelegates: L10n.localizationsDelegates,
        supportedLocales: L10n.supportedLocales,
        home: MediaQuery(
          data: MediaQueryData(disableAnimations: still),
          child: Scaffold(
            body: HoldToConfirmButton(
              label: 'Erase',
              onConfirmed: () => confirmed++,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('a tap erases nothing', (tester) async {
    await pump(tester);
    await tester.tap(find.byType(HoldToConfirmButton));
    await tester.pumpAndSettle();
    expect(confirmed, 0);
  });

  testWidgets('letting go early erases nothing', (tester) async {
    await pump(tester);
    final g = await tester.startGesture(
      tester.getCenter(find.text('Erase').first),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 800));
    await g.up();
    await tester.pumpAndSettle();
    expect(confirmed, 0);
  });

  for (final still in [false, true]) {
    testWidgets('holding confirms once (reduced motion: $still)', (
      tester,
    ) async {
      await pump(tester, still: still);
      final g = await tester.startGesture(
        tester.getCenter(find.text('Erase').first),
      );
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
      expect(confirmed, 0, reason: 'the hold is just as long either way');
      await tester.pump(HoldToConfirmButton.holdFor);
      await g.up();
      await tester.pumpAndSettle();
      expect(confirmed, 1);
    });
  }

  testWidgets('a screen reader confirms with one activation', (tester) async {
    final handle = tester.ensureSemantics();
    await pump(tester);
    tester.semantics.tap(find.semantics.byLabel('Erase'));
    await tester.pumpAndSettle();
    expect(confirmed, 1);
    handle.dispose();
  });
}
