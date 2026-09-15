import 'package:equatable/equatable.dart';

class SaleItemEntity extends Equatable {
  final int productId;
  final String productName;
  final int quantity;
  final double sellingPrice;
  final double wholesalePrice;

  const SaleItemEntity({
    required this.productId,
    required this.productName,
    required this.quantity,
    required this.sellingPrice,
    required this.wholesalePrice,
  });

  double get subtotal => sellingPrice * quantity;
  double get profit => (sellingPrice - wholesalePrice) * quantity;

  @override
  List<Object?> get props => [productId, productName, quantity, sellingPrice, wholesalePrice];
}