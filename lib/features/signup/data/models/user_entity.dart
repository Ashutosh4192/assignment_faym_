import '../../domain/entities/user_entity.dart';

class UserModel {
  final String fullName;
  final String? email;
  final String signupType;
  final String? username;
  final DateTime? dob;
  final String? gender;
  final String? instagram;
  final String? youtube;

  UserModel({
    required this.fullName,
    required this.signupType,
    this.email,
    this.username,
    this.dob,
    this.gender,
    this.instagram,
    this.youtube,
  });

  UserEntity toEntity() {
    return UserEntity(
      fullName: fullName,
      email: email,
      signupType: signupType,
      username: username,
      dob: dob,
      gender: gender,
      instagram: instagram,
      youtube: youtube,
    );
  }
}
