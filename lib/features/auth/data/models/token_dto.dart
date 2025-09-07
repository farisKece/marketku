import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/token.dart';
part 'token_dto.freezed.dart';
part 'token_dto.g.dart';

@freezed
abstract class TokenDto with _$TokenDto {
  const factory TokenDto({required String token}) = _TokenDto;
  factory TokenDto.fromJson(Map<String, dynamic> json) =>
      _$TokenDtoFromJson(json);
}

extension TokenDtoX on TokenDto {
  Token toEntity() => Token(token);
}
