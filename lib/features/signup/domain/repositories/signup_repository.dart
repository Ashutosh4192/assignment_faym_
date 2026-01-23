import '../entities/user_entity.dart';

abstract class SignupRepository {
  Future<UserEntity> googleSignup();
  Future<UserEntity> manualSignup(UserEntity user);
}
