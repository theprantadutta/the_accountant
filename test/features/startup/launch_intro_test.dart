import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:the_accountant/features/authentication/presentation/widgets/auth_wrapper.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';

/// An ordinary wait shows only the scene; a long one, like a restore, must
/// explain itself with a status line and a tip.
void main() {
  Future<void> pumpIntro(WidgetTester tester) => tester.pumpWidget(
    const MaterialApp(
      locale: Locale('en'),
      supportedLocales: L10n.supportedLocales,
      localizationsDelegates: [
        L10n.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      home: AuthLoadingScreen(),
    ),
  );

  double statusOpacity(WidgetTester tester) => tester
      .widget<Opacity>(
        find
            .ancestor(
              of: find.text('Counting your coins…'),
              matching: find.byType(Opacity),
            )
            .first,
      )
      .opacity;

  testWidgets('it says nothing through an ordinary wait', (tester) async {
    await pumpIntro(tester);
    await tester.pump(const Duration(milliseconds: 850));

    expect(statusOpacity(tester), 0);
  });

  testWidgets('it explains itself when the wait runs long', (tester) async {
    await pumpIntro(tester);
    await tester.pump(const Duration(milliseconds: 900));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 400));

    expect(statusOpacity(tester), 1);
    expect(tester.hasRunningAnimations, isTrue);
  });

  testWidgets('leaving before it starts leaves nothing behind', (tester) async {
    await pumpIntro(tester);
    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(seconds: 1));
  });
}
