import 'package:flutter/material.dart';
import 'package:cleanarchitecturetemplate/features/auth/domain/entities/signup_entity.dart';
import 'package:cleanarchitecturetemplate/features/auth/domain/usecases/signup_usecase.dart';

enum SignupStatus { idle, loading, success, failure }

class SignupProvider extends ChangeNotifier {
  final SignupUseCase _signupUseCase;

  SignupProvider(this._signupUseCase);

  SignupStatus _status = SignupStatus.idle;
  String? _errorMessage;

  SignupStatus get status => _status;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == SignupStatus.loading;

  Future<bool> signup({
    required String name,
    required String password,
    required String country,
  }) async {
    _status = SignupStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      await _signupUseCase(
        SignupEntity(name: name, password: password, country: country),
      );
      _status = SignupStatus.success;
      notifyListeners();
      return true;
    } catch (e) {
      _status = SignupStatus.failure;
      _errorMessage = e.toString();
      notifyListeners();
      return false;
    }
  }

  void reset() {
    _status = SignupStatus.idle;
    _errorMessage = null;
    notifyListeners();
  }
}

