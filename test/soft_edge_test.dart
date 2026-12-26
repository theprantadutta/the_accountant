import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:the_accountant/shared/widgets/sunrise/soft_edge.dart';
import 'package:the_accountant/shared/widgets/sunrise/sunrise_background.dart';

void main() {
  final list = SoftEdge(
    child: ListView(children: const [SizedBox(height: 3000)]),
  );

  Future<bool> drawsWholePageOffScreen(WidgetTester tester, Widget page) async {
    await tester.pumpWidget(MaterialApp(home: page));
    await tester.drag(find.byType(ListView), const Offset(0, -300));
    await tester.pump();
    final edge = tester.renderObject(
      find
          .descendant(
            of: find.byType(SoftEdge),
            matching: find.byElementPredicate(
              (e) => e.renderObject is SoftEdgeRender,
            ),
          )
          .first,
    );
    // ignore: invalid_use_of_protected_member
    return edge.debugLayer is ShaderMaskLayer;
  }

  testWidgets('paints the sky again over the edge', (tester) async {
    expect(
      await drawsWholePageOffScreen(tester, SunriseBackground(child: list)),
      isFalse,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('fades the content itself over anything else', (tester) async {
    expect(
      await drawsWholePageOffScreen(
        tester,
        SunriseBackground(
          child: ColoredBox(
            color: const Color(0xFF00FF00),
            child: Material(color: const Color(0xFF123456), child: list),
          ),
        ),
      ),
      isTrue,
    );
  });
}
