import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise.dart';

import '../helpers/localized_app.dart';

/// The moon's near edge in a hero card, as a share of the card's width.
const _moon = .73;

void main() {
  Future<(Rect, Rect)> pump(
    WidgetTester tester,
    String text,
    Locale locale,
  ) async {
    tester.view.physicalSize = const Size(393, 851);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      localizedApp(
        locale: locale,
        home: Scaffold(
          body: Center(
            child: SizedBox(
              width: 361,
              child: GradientCard(
                height: 172,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [HeroFigure(text)],
                ),
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    return (
      tester.getRect(find.text(text)),
      tester.getRect(find.byType(GradientCard)),
    );
  }

  testWidgets('a long figure stops short of the moon, both ways', (
    tester,
  ) async {
    const long = '722,920,000,000 ﷼';
    var (figure, card) = await pump(tester, long, const Locale('en'));
    expect(figure.left - card.left, lessThan(30));
    expect(figure.right, lessThan(card.left + card.width * _moon));

    (figure, card) = await pump(tester, long, const Locale('fa'));
    expect(card.right - figure.right, lessThan(30));
    expect(figure.left, greaterThan(card.right - card.width * _moon));
  });

  testWidgets('a short figure keeps its size and its side', (tester) async {
    final (figure, card) = await pump(tester, r'$81', const Locale('fa'));
    expect(card.right - figure.right, lessThan(30));
    expect(figure.height, greaterThan(40));
  });
}
