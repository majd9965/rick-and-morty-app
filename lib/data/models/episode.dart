class Episode {
  late int id;
  late String name;
  late String airDate;
  late String episode;
  late List<String> characters;

  Episode.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    airDate = json['air_date'];
    episode = json['episode'];
    characters = List<String>.from(json['characters']);
  }
}