import 'package:equatable/equatable.dart';
import '../../domain/entities/sale_entity.dart';
import '../../domain/entities/sale_item_entity.dart';

enum SalesStatus { initial, loading, loaded, success, error }

class SalesState extends Equatable {
  final SalesStatus status;
  final List<SaleEntity> sales;
  final List<SaleItemEntity> cart;
  final String? errorMessage;
  final String searchQuery;

  const SalesState({
    this.status = SalesStatus.initial,
    this.sales = const [],
    this.cart = const [],
    this.errorMessage,
    this.searchQuery = '',
  });

  double get cartTotalAmount => cart.fold(0.0, (sum, item) => sum + item.subtotal);
  double get cartTotalProfit => cart.fold(0.0, (sum, item) => sum + item.profit);
  int get cartTotalItemsCount => cart.fold(0, (sum, item) => sum + item.quantity);

  SalesState copyWith({
    SalesStatus? status,
    List<SaleEntity>? sales,
    List<SaleItemEntity>? cart,
    String? errorMessage,
    String? searchQuery,
  }) {
    return SalesState(
      status: status ?? this.status,
      sales: sales ?? this.sales,
      cart: cart ?? this.cart,
      errorMessage: errorMessage,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [status, sales, cart, errorMessage, searchQuery];
}