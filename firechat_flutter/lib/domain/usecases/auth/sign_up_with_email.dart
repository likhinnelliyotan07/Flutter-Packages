import '../../entities/user_entity.dart';
import '../../repositories/auth_repository.dart';

class SignUpWithEmail {
  final AuthRepository repository;

  SignUpWithEmail(this.repository);

  Future<UserEntity> call(String email, String password, String displayName) {
    return repository.signUpWithEmailAndPassword(email, password, displayName);
  }
}
