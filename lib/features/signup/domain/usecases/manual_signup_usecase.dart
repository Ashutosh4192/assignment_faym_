import '../entities/user_entity.dart';
import '../repositories/signup_repository.dart';

class ManualSignupUseCase {
  final SignupRepository repository;

  ManualSignupUseCase(this.repository);

  Future<UserEntity> call(UserEntity user) {
    return repository.manualSignup(user);
  }
}
