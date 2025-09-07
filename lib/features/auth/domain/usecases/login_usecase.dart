import 'package:marketku/core/error/result.dart';
import 'package:marketku/features/auth/domain/entities/token.dart';
import 'package:marketku/features/auth/domain/repositories/auth_repository.dart';

class LoginUsecase {
  final AuthRepository repo;
  LoginUsecase(this.repo);
  Future<Result<Token>> call(String username, String password) =>
      repo.login(username: username, password: password);
}
