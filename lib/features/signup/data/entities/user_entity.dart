class UserEntity {
  final String fullName;
  final String? email;
  final String username;
  final DateTime dob;
  final String gender;
  final String instagram;
  final String youtube;
  final String signupType;

  UserEntity({
    required this.fullName,
    this.email,
    required this.username,
    required this.dob,
    required this.gender,
    required this.instagram,
    required this.youtube,
    required this.signupType,
  });
}
