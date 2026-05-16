import 'package:equatable/equatable.dart';

class PurchaseItem {
  final String productId;
  final String productName;
  final int quantity;
  final double unitPrice;
  final double total;

  const PurchaseItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.unitPrice,
    required this.total,
  });

  Map<String, dynamic> toMap() => {
    'productId': productId,
    'productName': productName,
    'quantity': quantity,
    'unitPrice': unitPrice,
    'total': total,
  };

  factory PurchaseItem.fromMap(Map<String, dynamic> map) => PurchaseItem(
    productId: map['productId'] as String,
    productName: map['productName'] as String,
    quantity: map['quantity'] as int,
    unitPrice: (map['unitPrice'] as num).toDouble(),
    total: (map['total'] as num).toDouble(),
  );
}

class PurchaseModel extends Equatable {
  final String id;
  final String invoiceNumber;
  final String? supplierName;
  final List<PurchaseItem> items;
  final double subtotal;
  final double discount;
  final double total;
  final double paid;
  final double remaining;
  final String status;
  final String? notes;
  final String createdBy;
  final DateTime createdAt;

  const PurchaseModel({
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

  Map<String, dynamic> toMap() => {
    'id': id,
    'invoiceNumber': invoiceNumber,
    'supplierName': supplierName,
    'items': items.map((e) => e.toMap()).toList(),
    'subtotal': subtotal,
    'discount': discount,
    'total': total,
    'paid': paid,
    'remaining': remaining,
    'status': status,
    'notes': notes,
    'createdBy': createdBy,
    'createdAt': createdAt.toIso8601String(),
  };

  factory PurchaseModel.fromMap(Map<String, dynamic> map) => PurchaseModel(
    id: map['id'] as String,
    invoiceNumber: map['invoiceNumber'] as String,
    supplierName: map['supplierName'] as String?,
    items: (map['items'] as List).map((e) => PurchaseItem.fromMap(e as Map<String, dynamic>)).toList(),
    subtotal: (map['subtotal'] as num).toDouble(),
    discount: (map['discount'] as num?)?.toDouble() ?? 0,
    total: (map['total'] as num).toDouble(),
    paid: (map['paid'] as num?)?.toDouble() ?? 0,
    remaining: (map['remaining'] as num?)?.toDouble() ?? 0,
    status: map['status'] as String? ?? 'completed',
    notes: map['notes'] as String?,
    createdBy: map['createdBy'] as String,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );

  PurchaseModel copyWith({
    String? id,
    String? invoiceNumber,
    String? supplierName,
    List<PurchaseItem>? items,
    double? subtotal,
    double? discount,
    double? total,
    double? paid,
    double? remaining,
    String? status,
    String? notes,
    String? createdBy,
    DateTime? createdAt,
  }) => PurchaseModel(
    id: id ?? this.id,
    invoiceNumber: invoiceNumber ?? this.invoiceNumber,
    supplierName: supplierName ?? this.supplierName,
    items: items ?? this.items,
    subtotal: subtotal ?? this.subtotal,
    discount: discount ?? this.discount,
    total: total ?? this.total,
    paid: paid ?? this.paid,
    remaining: remaining ?? this.remaining,
    status: status ?? this.status,
    notes: notes ?? this.notes,
    createdBy: createdBy ?? this.createdBy,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [id, invoiceNumber, total, status, createdAt];
}
