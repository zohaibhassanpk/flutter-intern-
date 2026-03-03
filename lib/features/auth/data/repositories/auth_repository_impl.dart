import '../../domain/entities/signup_entity.dart';
import '../../domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  // TODO: inject AuthRemoteDataSource here when API is ready
  // final AuthRemoteDataSource remoteDataSource;
  // AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> signup(SignupEntity entity) async {
    // TODO: delegate to remoteDataSource.signup(SignupModel(...))
    await Future.delayed(const Duration(seconds: 2)); // Simulated network call
  }
}

