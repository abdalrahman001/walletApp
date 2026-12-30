import 'package:firebase_auth/firebase_auth.dart';

class UserModel {
  static String tableName='users';
  String id;
  String name;
  String email;
  DateTime? dateOfBirth;
  String? mobile;

  UserModel({
    this.mobile,
    required this.name,
    this.dateOfBirth,
    required this.email,
    required this.id,
  });

  UserModel copyWith(
      {String? name, String? email, String? mobile, DateTime? dateOfBirth, String? id}) =>
      UserModel(name: name ?? this.name,
        email: email ?? this.email,
        dateOfBirth: dateOfBirth ?? this.dateOfBirth,
        mobile: mobile ?? this.mobile,
        id: id ?? this.id,
      );
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'mobile': mobile,
      'dateOfBirth': dateOfBirth,
      'id': id,
    };
  }
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      name: map['name'],
      email: map['email'],
      mobile: map['mobile'],
      dateOfBirth: map['dateOfBirth'],
      id: map['id'],
    );

  }
  @override
  String toString() {
    return 'UserModel(name: $name, email: $email, mobile: $mobile, dateOfBirth: $dateOfBirth, id: $id)';
  }
}

