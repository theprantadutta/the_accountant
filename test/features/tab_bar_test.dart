import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/l10n/generated/app_localizations.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';

import '../helpers/localized_app.dart';

/// The floating tab bar: its highlight, and the menu under a held Add.
void main() {
  late List<int> tapped;
  late List<String> added;

  Future<void> pump(
    WidgetTester tester, {
    double width = 360,
    Locale locale = const Locale('en'),
    double textScale = 1,
  }) async {
    tapped = [];
    added = [];
    tester.view.physicalSize = Size(width, 720);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final l10n = lookupL10n(locale);
    var index = 0;
    await tester.pumpWidget(
      localizedApp(
        locale: locale,
        home: MediaQuery.withClampedTextScaling(
          minScaleFactor: textScale,
          maxScaleFactor: textScale,
          child: StatefulBuilder(
            builder: (context, setState) => Scaffold(
              bottomNavigationBar: SunriseTabBar(
                currentIndex: index,
                onTap: (i) => setState(() {
                  tapped.add(i);
                  index = i;
                }),
                onAdd: () => added.add('tap'),
                addLabel: l10n.navAdd,
                addActions: [
                  for (final label in [
                    l10n.shortcutAddExpense,
                    l10n.shortcutAddIncome,
                    l10n.shortcutScanReceipt,
                  ])
                    SunriseAddAction(
                      icon: Symbols.add_rounded,
                      label: label,
                      onTap: () => added.add(label),
                    ),
                ],
                items: [
                  for (final (i, label) in [
                    l10n.navToday,
                    l10n.navTransactions,
                    l10n.navStats,
                    l10n.navMore,
                  ].indexed)
                    SunriseTabItem(
                      icon: Symbols.sunny_rounded,
                      label: label,
                      motion: SunriseTabMotion.values[i],
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  double highlight(WidgetTester tester) =>
      tester.getCenter(find.byKey(const Key('tab_highlight'))).dx;

  testWidgets('the highlight glides to the chosen tab', (tester) async {
    await pump(tester);
    final from = highlight(tester);
    await tester.tap(find.text('More'));
    expect(tapped, [3]);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 60));
    final midway = highlight(tester);
    await tester.pumpAndSettle();
    final to = highlight(tester);
    expect(midway, inExclusiveRange(from, to));
    expect(to, closeTo(tester.getCenter(find.text('More')).dx, 1));
  });

  testWidgets('the highlight is a pill behind the icon, clear of the word', (
    tester,
  ) async {
    await pump(tester);
    await tester.tap(find.text('Transactions'));
    await tester.pumpAndSettle();
    final pill = find.byKey(const Key('tab_highlight'));
    final box = tester.widget<DecoratedBox>(
      find.descendant(of: pill, matching: find.byType(DecoratedBox)),
    );
    final size = tester.getSize(pill);
    expect(
      (box.decoration as BoxDecoration).borderRadius,
      BorderRadius.circular(size.height / 2),
    );
    expect(
      tester.getBottomLeft(pill).dy,
      lessThan(tester.getTopLeft(find.text('Transactions')).dy),
    );
    expect(
      tester.getBottomRight(pill).dx,
      lessThan(tester.getTopLeft(find.byIcon(Symbols.add_rounded)).dx - 11),
    );
  });

  testWidgets('every word is the same size, and none changes when chosen', (
    tester,
  ) async {
    await pump(tester);
    const words = ['Today', 'Transactions', 'Stats', 'More'];
    Set<double?> sizes() => {
      for (final w in words) tester.widget<Text>(find.text(w)).style?.fontSize,
    };
    final before = sizes();
    expect(before, hasLength(1));
    await tester.tap(find.text('Transactions'));
    await tester.pumpAndSettle();
    expect(sizes(), before);
  });

  testWidgets('it sits under the right tab right-to-left', (tester) async {
    await pump(tester, locale: const Locale('fa'));
    final more = find.text(lookupL10n(const Locale('fa')).navMore);
    await tester.tap(more);
    await tester.pumpAndSettle();
    expect(highlight(tester), closeTo(tester.getCenter(more).dx, 1));
  });

  testWidgets('a tap adds; a hold offers what to add', (tester) async {
    await pump(tester);
    final add = find.byIcon(Symbols.add_rounded);
    await tester.tap(add);
    await tester.pump(const Duration(milliseconds: 400));
    expect(added, ['tap']);

    await tester.longPress(add);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Add income'));
    await tester.pumpAndSettle();
    expect(added, ['tap', 'Add income']);
    expect(find.text('Add income'), findsNothing);
  });

  testWidgets('the menu closes on its × without adding', (tester) async {
    await pump(tester);
    final at = tester.getCenter(find.byIcon(Symbols.add_rounded));
    await tester.longPressAt(at);
    await tester.pumpAndSettle();
    expect(find.text('Scan receipt'), findsOneWidget);
    await tester.tapAt(at);
    await tester.pumpAndSettle();
    expect(find.text('Scan receipt'), findsNothing);
    expect(added, isEmpty);
  });

  for (final locale in L10n.supportedLocales) {
    testWidgets('fits a small phone with large text: $locale', (tester) async {
      await pump(tester, width: 320, locale: locale, textScale: 1.5);
      expect(tester.takeException(), isNull);
      await tester.longPress(find.byIcon(Symbols.add_rounded));
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull);
    });
  }
}
