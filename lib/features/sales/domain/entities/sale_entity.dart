import 'package:equatable/equatable.dart';
import 'sale_item_entity.dart';

class SaleEntity extends Equatable {
  final int id;
  final DateTime date;
  final double totalAmount;
  final double totalProfit;
  final List<SaleItemEntity> items;

  const SaleEntity({
    required this.id,
    required this.date,
    required this.totalAmount,
    required this.totalProfit,
    required this.items,
  });

  int get totalItemsCount => items.fold(0, (sum, item) => sum + item.quantity);

  @override
  List<Object?> get props => [id, date, totalAmount, totalProfit, items];
}