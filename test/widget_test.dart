import 'package:flutter_test/flutter_test.dart';
import 'package:camille_teste_1/main.dart';

void main() {
  testWidgets('Dashboard principal exibe resumo das demandas',
      (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Dashboard de demandas e status'), findsOneWidget);
    expect(find.text('Total de demandas'), findsOneWidget);
    expect(find.text('12'), findsOneWidget);
    expect(find.text('Grafico por time'), findsOneWidget);
  });
}
