import 'package:flutter_test/flutter_test.dart';
import 'package:marketku/core/error/exception.dart';
import 'package:marketku/core/error/failure.dart';
import 'package:marketku/core/error/result.dart';
import 'package:marketku/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:marketku/features/auth/data/models/login_request_dto.dart';
import 'package:marketku/features/auth/data/models/token_dto.dart';
import 'package:marketku/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:mocktail/mocktail.dart';

class _MockRemote extends Mock implements AuthRemoteDataSource {}

void main() {
  late _MockRemote remote;
  late AuthRepositoryImpl repo;
  setUpAll(() {
    registerFallbackValue(LoginRequestDto(username: 'dummy', password: 'dummy'));
  });

  setUp(() {
    remote = _MockRemote();
    repo = AuthRepositoryImpl(remote);
  });

  test('login success -> Result.success', () async {
    when(
      () => remote.login(any(that: isA<LoginRequestDto>())),
    ).thenAnswer((_) async => const TokenDto(token: 'abc'));

    final res = await repo.login(username: 'u', password: 'x');
    expect(res.isSuccess, true);
    expect(res.dataOrNull?.token, 'abc');
  });

  test('wrong cred -> Result.failure(AuthFailure)', () async {
    when(
      () => remote.login(any(that: isA<LoginRequestDto>())),
    ).thenThrow(AuthException('Username/password salah'));

    final res = await repo.login(username: 'u', password: 'x');
    final msg = res.failureOrNull?.when(
      network: (m) => m,
      server: (m) => m,
      auth: (m) => m,
    );
    expect(msg, 'Username/password salah');
  });

  test('unknow -> Result.failure(NetworkFailure)', () async {
    when(
      () => remote.login(any(that: isA<LoginRequestDto>())),
    ).thenThrow(Exception('timeout'));

    final res = await repo.login(username: 'u', password: 'x');
    final msg = res.failureOrNull?.when(
      network: (m) => m,
      server: (m) => m,
      auth: (m) => m,
    );
    expect(msg, 'Terjadi kesalahan jaringan');
  });
}
