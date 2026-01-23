import 'package:google_sign_in/google_sign_in.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/signup_repository.dart';

class SignupRepositoryImpl implements SignupRepository {
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  @override
  Future<UserEntity> googleSignup() async {
    final account = await _googleSignIn.signIn();

    if (account == null) {
      throw Exception('Google Sign-In cancelled');
    }

    return UserEntity(
      fullName: account.displayName ?? '',
      email: account.email,
      signupType: 'Google',
    );
  }

  @override
  Future<UserEntity> manualSignup(UserEntity user) async {
    return user;
  }
}
