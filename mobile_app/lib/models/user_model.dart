class UserModel {
  final String uid;
  final String phone;
  final String? name;
  final String? email;

  UserModel({
    required this.uid,
    required this.phone,
    this.name,
    this.email,
  });

  Map<String, dynamic> toMap() {
    return {
      "uid": uid,
      "phone": phone,
      "name": name,
      "email": email,
      "createdAt": DateTime.now().toIso8601String(),
    };
  }
}