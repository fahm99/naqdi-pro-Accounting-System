import 'package:equatable/equatable.dart';

class PurchaseItemEntity extends Equatable {
  final String productId;
  final String productName;
  final int quantity;
  final double unitPrice;
  final double total;

  const PurchaseItemEntity({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    required this.total,
  });

  @override
  List<Object?> get props => [productId, productName, quantity, unitPrice, total];
}

class PurchaseEntity extends Equatable {
  final String id;
  final String invoiceNumber;
  final String? supplierName;
  final List<PurchaseItemEntity> items;
  final double subtotal;
  final double discount;
  final double total;
  final double paid;
  final double remaining;
  final String status;
  final String? notes;
  final String createdBy;
  final DateTime createdAt;

  const PurchaseEntity({
    required this.id,
    required this.invoiceNumber,
    this.supplierName,
    required this.items,
    required this.subtotal,
    this.discount = 0,
    required this.total,
    this.paid = 0,
    this.remaining = 0,
    this.status = 'completed',
    this.notes,
    required this.createdBy,
    required this.createdAt,
  });

  @override
  List<Object?> get props => [id, invoiceNumber, total, status, createdAt];
}
