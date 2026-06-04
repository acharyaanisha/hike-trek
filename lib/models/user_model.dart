class UserModel {
  final String id;
  final String phone;
  final String? name;
  final String? photoUrl;

  UserModel({required this.id, required this.phone, this.name, this.photoUrl});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      phone: json['phone'] as String,
      name: json['name'] as String?,
      photoUrl: json['photoUrl'] as String?,
    );
  }
}
