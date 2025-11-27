import '../../entities/user_entity.dart';
import '../../repositories/auth_repository.dart';

class SignInWithApple {
  final AuthRepository repository;

  SignInWithApple(this.repository);

  Future<UserEntity> call() {
    return repository.signInWithApple();
  }
}
