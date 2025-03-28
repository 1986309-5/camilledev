import 'package:camille_teste_1/app/galery/widgets/character_card_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:camille_teste_1/app/galery/model/character_model.dart';

void main() {
  // Teste 1: Verifica se o widget é exibido corretamente com dados válidos
  testWidgets('CharacterCard displays character information correctly', (WidgetTester tester) async {
    // Mock de um personagem
    final character = CharacterModel(
      id: 1,
      name: 'Iron Man',
      description: 'A billionaire industrialist and genius inventor, Tony Stark is the armored superhero Iron Man.',
    );

    // Build do widget
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CharacterCard(character: character),
        ),
      ),
    );

    // Verifica se o nome do personagem é exibido corretamente
    expect(find.text('Iron Man'), findsOneWidget);

    // Verifica se a descrição é exibida corretamente
    expect(find.text('A billionaire industrialist and genius inventor, Tony Stark is the armored superhero Iron Man.'), findsOneWidget);


  });

  // Teste 2: Verifica o caso em que o personagem não possui uma thumbnail (imagem)
  testWidgets('CharacterCard displays icon when no thumbnail is provided', (WidgetTester tester) async {
    // Mock de um personagem sem thumbnail
    final character = CharacterModel(
      id: 2,
      name: 'Spider-Man',
      description: 'Peter Parker is a young man who gained spider-like abilities and fights crime as Spider-Man.',
      thumbnail: null, // Sem thumbnail
    );

    // Build do widget
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: CharacterCard(character: character),
        ),
      ),
    );

    // Verifica se o nome do personagem é exibido corretamente
    expect(find.text('Spider-Man'), findsOneWidget);

    // Verifica se a descrição é exibida corretamente
    expect(find.text('Peter Parker is a young man who gained spider-like abilities and fights crime as Spider-Man.'), findsOneWidget);

    // Verifica se o ícone de imagem não suportada é exibido
    expect(find.byIcon(Icons.image_not_supported), findsOneWidget);
  }); 
}
