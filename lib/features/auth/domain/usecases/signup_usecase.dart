import '../entities/signup_entity.dart';
import '../repositories/auth_repository.dart';

class SignupUseCase {
  final AuthRepository repository;

  SignupUseCase(this.repository);

  Future<void> call(SignupEntity entity) async {
    await repository.signup(entity);
  }
}

