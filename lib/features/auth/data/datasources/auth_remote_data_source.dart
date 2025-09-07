import 'dart:convert';

import 'package:marketku/core/error/exception.dart';
import 'package:marketku/core/network/http_client.dart';
import 'package:marketku/features/auth/data/models/login_request_dto.dart';
import 'package:marketku/features/auth/data/models/token_dto.dart';

abstract class AuthRemoteDataSource {
  Future<TokenDto> login(LoginRequestDto body);
}

class AuthRemoteDataSourceHttp implements AuthRemoteDataSource {
  final HttpClient client; AuthRemoteDataSourceHttp(this.client);
  
  @override
  Future<TokenDto> login(LoginRequestDto body) async {
    final res = await client.post('/auth/login', body: body.toJson());
    if (res.statusCode == 200) {
      return TokenDto.fromJson(jsonDecode(res.body) as Map<String, dynamic>);
    }
    if (res.statusCode == 400 || res.statusCode == 401) {
      throw AuthException('Username/password salah');
    }
    throw ServerException('Gagal login (${res.statusCode})');
  }
}
