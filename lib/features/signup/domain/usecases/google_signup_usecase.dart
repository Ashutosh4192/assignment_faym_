import '../entities/user_entity.dart';
import '../repositories/signup_repository.dart';

class GoogleSignupUseCase {
  final SignupRepository repository;

  GoogleSignupUseCase(this.repository);

  Future<UserEntity> call() {
    return repository.googleSignup();
  }
}
