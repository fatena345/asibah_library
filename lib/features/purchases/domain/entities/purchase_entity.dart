import 'package:equatable/equatable.dart';
import 'purchase_item_entity.dart';

class PurchaseEntity extends Equatable {
  final int id;
  final DateTime date;
  final double totalAmount;
  final List<PurchaseItemEntity> items;

  const PurchaseEntity({
    required this.id,
    required this.date,
    required this.totalAmount,
    required this.items,
  });

  int get totalItemsCount => items.fold(0, (sum, item) => sum + item.quantity);

  @override
  List<Object?> get props => [id, date, totalAmount, items];
}