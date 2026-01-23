class UserEntity {
  final String fullName;
  final String? email;
  final String signupType;

  // Optional fields (manual signup only)
  final String? username;
  final DateTime? dob;
  final String? gender;
  final String? instagram;
  final String? youtube;

  UserEntity({
    required this.fullName,
    required this.signupType,
    this.email,
    this.username,
    this.dob,
    this.gender,
    this.instagram,
    this.youtube,
  });
}
