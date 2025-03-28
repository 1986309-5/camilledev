import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:camille_teste_1/app/galery/model/character_model.dart';
import 'package:camille_teste_1/app/galery/repositories/iMarvel_repository.dart';
import 'package:camille_teste_1/core/api_client.dart';

class MarvelRepository implements IMarvelRepository {
  final ApiClient _apiClient;

  MarvelRepository(this._apiClient);

  final String publicKey = 'fd0301d9c59f7bb9e18d104e6e77d269';
  final String privateKey = '7ca9876ff33b8ec0ff6ad76cfc112f523245592d';

  String _generateMd5(String input) {
    return md5.convert(utf8.encode(input)).toString();
  }

  @override
  Future<List<CharacterModel>> fetchCharacters(
      {int page = 1, int limit = 20}) async {
    try {
      //  retorno da API mockado
      final mockResponse = {
        "data": {
          "results": [
            {
              "id": 1,
              "name": "Iron Man",
              "description":
                  "A billionaire industrialist and genius inventor, Tony Stark is the armored superhero Iron Man.",
              "thumbnail": {
                "path":
                    "https://cdn.marvel.com/content/1x/002irm_ons_crd_03.jpg",
              }
            },
            {
              "id": 2,
              "name": "Spider-Man",
              "description":
                  "Peter Parker is a young man who gained spider-like abilities and fights crime as Spider-Man.",
              "thumbnail": {
                "path":
                    "https://cdn.marvel.com/content/1x/spidey02_ons_crd_01.jpg",
              }
            },
            {
              "id": 3,
              "name": "Captain America",
              "description":
                  "Steve Rogers is a super soldier, a patriotic icon of America and the leader of the Avengers.",
              "thumbnail": {
                "path":
                    "https://cdn.marvel.com/content/1x/capamericamc2_442.jpg",
              }
            },
            {
              "id": 4,
              "name": "Thor",
              "description":
                  "Thor is the God of Thunder and a founding member of the Avengers, wielding the enchanted hammer Mjolnir.",
              "thumbnail": {
                "path":
                    "https://cdn.marvel.com/content/1x/004tho_ons_crd_04.jpg",
              }
            },
            {
              "id": 5,
              "name": "Black Widow",
              "description":
                  "Natasha Romanoff, also known as Black Widow, is a highly skilled spy and an expert in hand-to-hand combat.",
              "thumbnail": {
                "path":
                    "https://cdn.marvel.com/content/1x/011blw_ons_crd_04.jpg",
              }
            },
            {
              "id": 6,
              "name": "Hulk",
              "description":
                  "Bruce Banner is a scientist who transforms into the mighty Hulk when enraged, with superhuman strength.",
              "thumbnail": {
                "path": "https://cdn.marvel.com/content/1x/hulk_2099ad.jpg",
              }
            },
            {
              "id": 7,
              "name": "Black Panther",
              "description":
                  "T'Challa is the King of Wakanda and the Black Panther, possessing enhanced senses, strength, and agility.",
              "thumbnail": {
                "path": "https://cdn.marvel.com/content/1x/bpan2099.jpg",
              }
            },
            {
              "id": 8,
              "name": "Doctor Strange",
              "description":
                  "Stephen Strange is a former neurosurgeon who became the Sorcerer Supreme after training in the mystical arts.",
              "thumbnail": {
                "path":
                    "https://cdn.marvel.com/content/1x/009drs_ons_crd_03.jpg",
              }
            }
          ]
        }
      };

      print("Simulação de resposta: $mockResponse");

      final List<Map<String, dynamic>>? results =
          mockResponse['data']?['results'];

      if (results == null) {
        return [];
      }

      return results.map((e) => CharacterModel.fromJson(e)).toList();
    } catch (e) {
      print("Erro ao buscar personagens: $e");
      throw Exception('Erro ao buscar personagens: $e');
    }
  }
}
