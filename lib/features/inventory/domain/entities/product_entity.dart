import 'package:equatable/equatable.dart';

class ProductEntity extends Equatable {
  final int id;
  final String name;
  final String category;
  final double wholesalePrice;
  final double sellingPrice;
  final int quantity;
  final int alertQuantity;
  final DateTime createdAt;

  const ProductEntity({
    required this.id,
    required this.name,
    required this.category,
    required this.wholesalePrice,
    required this.sellingPrice,
    required this.quantity,
    required this.alertQuantity,
    required this.createdAt,
  });

  double get profit => sellingPrice - wholesalePrice;
  bool get isLowStock => quantity <= alertQuantity;

  @override
  List<Object?> get props => [
        id,
        name,
        category,
        wholesalePrice,
        sellingPrice,
        quantity,
        alertQuantity,
        createdAt,
      ];
}