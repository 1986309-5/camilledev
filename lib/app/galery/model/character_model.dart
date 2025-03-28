class CharacterModel {
  final int id;
  final String name;
  final String description;
  final String? thumbnail;

  CharacterModel({
    required this.id,
    required this.name,
    required this.description,
    this.thumbnail,
  });

  factory CharacterModel.fromJson(Map<String, dynamic> json) {
    return CharacterModel(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      thumbnail: json['thumbnail']?['path'],  // Verifique como está acessando o path
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'thumbnail': thumbnail,
    };
  }
}
