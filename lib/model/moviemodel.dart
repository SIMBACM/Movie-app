class Moviemodel {
  int? id;
  String? name;
  String? description;
  bool watched;

  // constructor

  Moviemodel({this.id, this.name, this.description, this.watched = false});

  // Mapping

  Map<String, dynamic> moviemodel() {
    var mapping = <String, dynamic>{};
    if (id != null) {
      mapping['id'] = id;
    }
    mapping['name'] = name;
    mapping['description'] = description;
    mapping['watched'] = watched ? 1 : 0;

    return mapping;
  }
}
