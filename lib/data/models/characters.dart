class Character {
  late int charId;
  late String name;
  late String species;
  late String gender;
  late String type;
  late String image;
  late String origin;
  late String location;
  late String ifDeadOrAlive;
  late List<String> appearanceOfEpisodes;

  Character.fromJson(Map<String, dynamic> json) {
    charId = json['id'];
    name = json['name'];
    species = json['species'];
    gender = json['gender'];
    type = json['type'];
    image = json['image'];
    ifDeadOrAlive = json['status'];
    appearanceOfEpisodes = List<String>.from(json['episode']);
    origin = json['origin']['name'];
    location = json['location']['name'];
  }
}