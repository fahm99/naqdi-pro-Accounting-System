import 'package:equatable/equatable.dart';

class SaleItem {
  final String productId;
  final String productName;
  final int quantity;
  final double unitPrice;
  final double total;

  const SaleItem({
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

  factory SaleItem.fromMap(Map<String, dynamic> map) => SaleItem(
    productId: map['productId'] as String,
    productName: map['productName'] as String,
    quantity: map['quantity'] as int,
    unitPrice: (map['unitPrice'] as num).toDouble(),
    total: (map['total'] as num).toDouble(),
  );
}

class SaleModel extends Equatable {
  final String id;
  final String invoiceNumber;
  final String? customerId;
  final String? customerName;
  final List<SaleItem> items;
  final double subtotal;
  final double discount;
  final double total;
  final double paid;
  final double remaining;
  final String paymentMethod; // 'cash', 'credit', 'installment'
  final String status; // 'completed', 'pending', 'cancelled'
  final String? notes;
  final String createdBy;
  final DateTime createdAt;

  const SaleModel({
    required this.id,
    required this.invoiceNumber,
    this.customerId,
    this.customerName,
    required this.items,
    required this.subtotal,
    this.discount = 0,
    required this.total,
    this.paid = 0,
    this.remaining = 0,
    this.paymentMethod = 'cash',
    this.status = 'completed',
    this.notes,
    required this.createdBy,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'invoiceNumber': invoiceNumber,
    'customerId': customerId,
    'customerName': customerName,
    'items': items.map((e) => e.toMap()).toList(),
    'subtotal': subtotal,
    'discount': discount,
    'total': total,
    'paid': paid,
    'remaining': remaining,
    'paymentMethod': paymentMethod,
    'status': status,
    'notes': notes,
    'createdBy': createdBy,
    'createdAt': createdAt.toIso8601String(),
  };

  factory SaleModel.fromMap(Map<String, dynamic> map) => SaleModel(
    id: map['id'] as String,
    invoiceNumber: map['invoiceNumber'] as String,
    customerId: map['customerId'] as String?,
    customerName: map['customerName'] as String?,
    items: (map['items'] as List).map((e) => SaleItem.fromMap(e as Map<String, dynamic>)).toList(),
    subtotal: (map['subtotal'] as num).toDouble(),
    discount: (map['discount'] as num?)?.toDouble() ?? 0,
    total: (map['total'] as num).toDouble(),
    paid: (map['paid'] as num?)?.toDouble() ?? 0,
    remaining: (map['remaining'] as num?)?.toDouble() ?? 0,
    paymentMethod: map['paymentMethod'] as String? ?? 'cash',
    status: map['status'] as String? ?? 'completed',
    notes: map['notes'] as String?,
    createdBy: map['createdBy'] as String,
    createdAt: DateTime.parse(map['createdAt'] as String),
  );

  SaleModel copyWith({
    String? id,
    String? invoiceNumber,
    String? customerId,
    String? customerName,
    List<SaleItem>? items,
    double? subtotal,
    double? discount,
    double? total,
    double? paid,
    double? remaining,
    String? paymentMethod,
    String? status,
    String? notes,
    String? createdBy,
    DateTime? createdAt,
  }) => SaleModel(
    id: id ?? this.id,
    invoiceNumber: invoiceNumber ?? this.invoiceNumber,
    customerId: customerId ?? this.customerId,
    customerName: customerName ?? this.customerName,
    items: items ?? this.items,
    subtotal: subtotal ?? this.subtotal,
    discount: discount ?? this.discount,
    total: total ?? this.total,
    paid: paid ?? this.paid,
    remaining: remaining ?? this.remaining,
    paymentMethod: paymentMethod ?? this.paymentMethod,
    status: status ?? this.status,
    notes: notes ?? this.notes,
    createdBy: createdBy ?? this.createdBy,
    createdAt: createdAt ?? this.createdAt,
  );

  @override
  List<Object?> get props => [id, invoiceNumber, total, status, createdAt];
}
