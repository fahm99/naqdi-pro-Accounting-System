import 'package:equatable/equatable.dart';

class DamagedModel extends Equatable {
  final String id;
  final String productId;
  final String productName;
  final int quantity;
  final double lossAmount;
  final String reason;
  final String createdBy;
  final DateTime createdAt;

  const DamagedModel({
    required this.id,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.lossAmount,
    required this.reason,
    required this.createdBy,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'productId': productId,
    'productName': productName,
    'quantity': quantity,
    'lossAmount': lossAmount,
    'reason': reason,
    'createdBy': createdBy,
    'createdAt': createdAt.toIso8601String(),
  };

  factory DamagedModel.fromMap(Map<String, dynamic> map) => DamagedModel(
    id: map['id'] as String,
    productId: map['productId'] as String,
    productName: map['productName'] as String,
    quantity: map['quantity'] as int,
    lossAmount: (map['lossAmount'] as num).toDouble(),
    reason: map['reason'] as String,
    createdBy: map['createdBy'] as String,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );

  DamagedModel copyWith({
    String? id,
    String? productId,
    String? productName,
    int? quantity,
    double? lossAmount,
    String? reason,
    String? createdBy,
    DateTime? createdAt,
  }) => DamagedModel(
    id: id ?? this.id,
    productId: productId ?? this.productId,
    productName: productName ?? this.productName,
    quantity: quantity ?? this.quantity,
    lossAmount: lossAmount ?? this.lossAmount,
    reason: reason ?? this.reason,
    createdBy: createdBy ?? this.createdBy,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [id, productId, quantity, lossAmount, reason];
}
