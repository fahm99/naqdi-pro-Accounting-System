import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final String id;
  final String name;
  final String category;
  final double purchasePrice;
  final double salePrice;
  final int stock;
  final String? description;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.category,
    required this.purchasePrice,
    required this.salePrice,
    this.stock = 0,
    this.description,
  });

  @override
  List<Object?> get props => [id, name, category, purchasePrice, salePrice, stock];
}
