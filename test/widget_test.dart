import 'package:arvz_celik/responsive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  for (final width in [360, 450, 700, 1024]) {
    testWidgets('responsive layout at $width', (tester) async {
      await tester.pumpWidget(MediaQuery(
        data: MediaQueryData(size: Size(width.toDouble(), 800)),
        child: const Directionality(
          textDirection: TextDirection.ltr,
          child: Responsive(
            desktop: Text('1024'), tablet: Text('700'),
            mobileLarge: Text('450'), mobile: Text('360'),
          ),
        ),
      ));
      expect(find.text('$width'), findsOneWidget);
    });
  }
}
