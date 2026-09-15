import 'package:equatable/equatable.dart';

class PurchaseItemEntity extends Equatable {
  final int productId;
  final String productName;
  final int quantity;
  final double wholesalePrice;

  const PurchaseItemEntity({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.wholesalePrice,
  });

  double get subtotal => wholesalePrice * quantity;

  @override
  List<Object?> get props => [productId, productName, quantity, wholesalePrice];
}