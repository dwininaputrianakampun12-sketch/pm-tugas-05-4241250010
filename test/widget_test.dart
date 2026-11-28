
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pm_tugas_05_4241250010/main.dart';

void main() {
  testWidgets('Tombol favorit dapat berubah', (WidgetTester tester) async {
    await tester.pumpWidget(const DapurRasaApp());

    final tombolFavorit = find.byKey(
      const ValueKey('favorit-Soto Medan'),
    );

    await tester.scrollUntilVisible(
      tombolFavorit,
      300,
      scrollable: find.byType(Scrollable).first,
    );

    await tester.tap(tombolFavorit);
    await tester.pump();

    expect(find.byIcon(Icons.favorite), findsOneWidget);

    expect(
      find.text('Soto Medan ditambahkan ke favorit!'),
      findsOneWidget,
    );
  });
}
