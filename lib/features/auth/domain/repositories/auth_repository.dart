import 'package:marketku/core/error/result.dart';
import 'package:marketku/features/auth/domain/entities/token.dart';

abstract class AuthRepository {
  Future<Result<Token>> login({
    required String username,
    required String password,
  });
}
