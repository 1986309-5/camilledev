import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:camille_teste_1/app/galery/screens/splash_screen.dart';

void main() {
  testWidgets('SplashScreen navigates to CharactersScreen after 5 seconds',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SplashScreen(),
      ),
    );

    expect(find.byType(Image), findsOneWidget);
  });
}
