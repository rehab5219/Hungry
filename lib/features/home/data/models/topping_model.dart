class ToppingModel {
  int? id;
  String? name;
  String? image;

  ToppingModel({this.id, this.name, this.image});

  factory ToppingModel.fromJson(Map<String, dynamic> json) => ToppingModel(
    id: json['id'] as int?,
    name: json['name'] as String?,
    image: json['image'] as String?,
  );

  Map<String, dynamic> toJson() => {'id': id, 'name': name, 'image': image};
}
