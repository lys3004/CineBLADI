import 'package:flutter_test/flutter_test.dart';

import 'package:cinebladi/main.dart';

void main() {
  testWidgets('Welcome screen opens the sign-in screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());
    await tester.pumpAndSettle();

    expect(
      find.text(
        'Bienvenue sur CINEBLADI, la première application de vente de billets de cinéma en Algérie.',
      ),
      findsOneWidget,
    );

    await tester.tap(find.text('Entrer'));
    await tester.pumpAndSettle();
    expect(find.text('Se Connecter'), findsOneWidget);
  });
}
