import 'package:camille_teste_1/app/galery/model/character_model.dart';

abstract class IMarvelRepository {
  Future<List<CharacterModel>> fetchCharacters();
}
