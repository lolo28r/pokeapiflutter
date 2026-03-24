class PokemonCard {
  final String id;
  final String name;
  final String imageUrl;
  final List<String>? types;
  final String? rarity;
  final String? level;
  final String? hp;
  final List<String>? abilities;

  PokemonCard({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.types,
    this.rarity,
    this.level,
    this.hp,
    this.abilities,
  });

  factory PokemonCard.fromJson(Map<String, dynamic> json) {
    var typesFromJson = json['types'] as List?;
    List<String>? typesList = typesFromJson?.map((t) => t.toString()).toList();

    return PokemonCard(
      id: json['id'],
      name: json['name'],
      imageUrl: json['images']['large'],
      types: typesList,
      rarity: json['rarity'],
      level: json['level'],
      hp: json['hp'],
    );
  }
}
