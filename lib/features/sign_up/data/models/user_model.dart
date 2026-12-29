import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  String id;
  String name;
  String email;
  DateTime? dateOfBirth;
  int? mobile;

  UserModel({
    this.mobile,
    required this.name,
    this.dateOfBirth,
    required this.email,
    required this.id,
  });

  UserModel copyWith(
      {String? name, String? email, int? mobile, DateTime? dateOfBirth, String? id}) =>
      UserModel(name: name ?? this.name,
        email: email ?? this.email,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        mobile: mobile ?? this.mobile,
        id: id ?? this.id,
      );
}
