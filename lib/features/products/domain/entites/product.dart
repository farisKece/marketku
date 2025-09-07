import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final int id;
  final String title;
  final num price;

  const Product({required this.id, required this.title, required this.price});
  
  @override
  List<Object?> get props => [id, title, price];
  
}