import 'package:flutter/material.dart';
import 'package:camille_teste_1/app/galery/repositories/marvel_repository.dart';
import 'package:camille_teste_1/app/galery/model/character_model.dart';

class CharacterProvider extends ChangeNotifier {
  final MarvelRepository _repository;

  List<CharacterModel> _characters = [];
  List<CharacterModel> get characters => _characters;

  bool _isLoading = false;
  bool get isLoading => _isLoading;

  int _page = 1;

  CharacterProvider(this._repository);

  Future<void> loadCharacters() async {
    if (_isLoading) return;
    _isLoading = true;
    notifyListeners();

    try {
      final newCharacters = await _repository.fetchCharacters(page: _page);

      _characters = newCharacters;
      _page++;
    } catch (e) {
      print('Erro ao carregar personagens: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadMoreCharacters() async {
    if (_isLoading) return;
    _isLoading = true;
    notifyListeners();

    try {
      final moreCharacters = await _repository.fetchCharacters(page: _page);

      _characters.addAll(moreCharacters);
      _page++;
    } catch (e) {
      print('Erro ao carregar mais personagens: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
