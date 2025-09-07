import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:marketku/features/products/domain/entites/product.dart';
part 'product_dto.freezed.dart';
part 'product_dto.g.dart';

@freezed
abstract class ProductDto with _$ProductDto {
  const factory ProductDto({
    required int id,
    required String title,
    required num price,
  }) = _ProductDto;
  factory ProductDto.fromJson(Map<String, dynamic> json) =>
      _$ProductDtoFromJson(json);
}

extension ProductDtoX on ProductDto {
  Product toEntity() => Product(id: id, title: title, price: price);
}
