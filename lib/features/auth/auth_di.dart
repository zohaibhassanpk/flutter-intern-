import 'package:cleanarchitecturetemplate/app/injection_container.dart';
import 'data/repositories/auth_repository_impl.dart';
import 'domain/repositories/auth_repository.dart';
import 'domain/usecases/signup_usecase.dart';
import 'package:cleanarchitecturetemplate/features/signup/providers/signup_provider.dart';

class AuthDi {
  void init() {
    // Repository
    di.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl());

    // Use Cases
    di.registerLazySingleton(() => SignupUseCase(di()));

    // Providers (presentation)
    di.registerFactory(() => SignupProvider(di()));
  }
}

// Usage example:
// ChangeNotifierProvider(
//   create: (_) => di<SignupProvider>(),
