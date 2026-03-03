import '../entities/signup_entity.dart';

abstract class AuthRepository {
  Future<void> signup(SignupEntity entity);
}

