import 'package:camille_teste_1/app/galery/model/character_model.dart';

import 'package:flutter/material.dart';

class CharacterCard extends StatelessWidget {
  final CharacterModel character;

  const CharacterCard({super.key, required this.character});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.grey[300],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
      child: ListTile(
        leading: character.thumbnail != null
            ? ClipOval(
                child: Image.network(character.thumbnail!,
                    width: 50, height: 50, fit: BoxFit.cover),
              )
            : const Icon(Icons.image_not_supported, size: 50),
        title: Text(
          character.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              character.description.isNotEmpty
                  ? character.description
                  : "Sem descrição",
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 12),
            ),
          ],
        ),
        onTap: () {},
      ),
    );
  }
}
