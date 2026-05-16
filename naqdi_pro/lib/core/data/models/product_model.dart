import 'package:equatable/equatable.dart';

class ProductModel extends Equatable {
  final String id;
  final String name;
  final String category;
  final double purchasePrice;
  final double salePrice;
  final int stock;
  final String? description;
  final DateTime createdAt;

  const ProductModel({
    required this.id,
    required this.name,
    required this.category,
    required this.purchasePrice,
    required this.salePrice,
    this.stock = 0,
    this.description,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'category': category,
    'purchasePrice': purchasePrice,
    'salePrice': salePrice,
    'stock': stock,
    'description': description,
    'createdAt': createdAt.toIso8601String(),
  };

  factory ProductModel.fromMap(Map<String, dynamic> map) => ProductModel(
    id: map['id'] as String,
    name: map['name'] as String,
    category: map['category'] as String,
    purchasePrice: (map['purchasePrice'] as num).toDouble(),
    salePrice: (map['salePrice'] as num).toDouble(),
    stock: map['stock'] as int? ?? 0,
    description: map['description'] as String?,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );

  ProductModel copyWith({
    String? id,
    String? name,
    String? category,
    double? purchasePrice,
    double? salePrice,
    int? stock,
    String? description,
    DateTime? createdAt,
  }) => ProductModel(
    id: id ?? this.id,
    name: name ?? this.name,
    category: category ?? this.category,
    purchasePrice: purchasePrice ?? this.purchasePrice,
    salePrice: salePrice ?? this.salePrice,
    stock: stock ?? this.stock,
    description: description ?? this.description,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [id, name, category, purchasePrice, salePrice, stock];
}
