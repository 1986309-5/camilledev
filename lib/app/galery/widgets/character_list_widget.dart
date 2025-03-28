import 'package:camille_teste_1/app/galery/model/character_model.dart';
import 'package:camille_teste_1/app/galery/widgets/character_card_widget.dart';
import 'package:flutter/material.dart';

class CharacterList extends StatelessWidget {
  final List<CharacterModel> characters;
  final bool isLoading;
  final ScrollController controller;

  const CharacterList({
    super.key,
    required this.characters,
    required this.isLoading,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index == characters.length) {
            return const Center(child: CircularProgressIndicator());
          }
          return CharacterCard(character: characters[index]);
        },
        childCount: characters.length + (isLoading ? 1 : 0),
      ),
    );
  }
}
