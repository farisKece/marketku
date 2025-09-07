import 'package:marketku/core/error/exception.dart';
import 'package:marketku/core/error/failure.dart';
import 'package:marketku/core/error/result.dart';
import 'package:marketku/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:marketku/features/auth/data/models/login_request_dto.dart';
import 'package:marketku/features/auth/data/models/token_dto.dart';
import 'package:marketku/features/auth/domain/entities/token.dart';
import 'package:marketku/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  AuthRepositoryImpl(this.remote);

  @override
  Future<Result<Token>> login({
    required String username,
    required String password,
  }) async {
    try {
      final dto = await remote.login(
        LoginRequestDto(username: username, password: password),
      );
      return Result.success(dto.toEntity());
    } on AuthException catch (e) {
      return Result.failure(Failure.auth(e.message));
    } on ServerException catch (e) {
      return Result.failure(Failure.network(e.message));
    } catch (_) {
      return const Result.failure(Failure.network("Terjadi kesalahan jaringan"));
    }
  }
}
