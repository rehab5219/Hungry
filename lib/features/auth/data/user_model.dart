class UserModel {
  final String name;
  final String email;
  final String password;
  final String? token;
  final String? image;
  final String? address;
  final String? visa;

  UserModel({
    required this.name,
    required this.email,
    required this.password,
    this.token,
    this.image,
    this.address,
    this.visa,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      name: json['name'] ?? '',
      email: json['email'] ?? '',
      password: json['password'] ?? '',
      token: json['token'],
      image: json['image'],
      address: json['address'],
      visa: json['Visa'],
    );
  }

  Map<String, dynamic> toJson() => {
    'name': name,
    'email': email,
    'password': password,
    'token': token,
    'image': image,
    'address': password,
    'Visa': visa,
  };
}
