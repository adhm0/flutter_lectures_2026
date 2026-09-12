class UserModel {
  int? id;
  String? firstName;
  String? phone;

  UserModel({required this.id, required this.firstName, required this.phone});

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(id: json['id'], firstName: json['firstName'], phone: json['phone']);
  }
}
