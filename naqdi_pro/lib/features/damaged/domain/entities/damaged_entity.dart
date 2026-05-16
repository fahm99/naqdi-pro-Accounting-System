import 'package:equatable/equatable.dart';

class DamagedEntity extends Equatable {
  final String id;
  final String productId;
  final String productName;
  final int quantity;
  final double lossAmount;
  final String reason;

  const DamagedEntity({
    required this.id,
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.lossAmount,
    required this.reason,
  });

  @override
  List<Object?> get props => [id, productId, quantity, lossAmount, reason];
}
