import 'package:equatable/equatable.dart';
import '../../domain/entities/product_entity.dart';

enum InventoryStatus { initial, loading, loaded, error, success }

class InventoryState extends Equatable {
  final InventoryStatus status;
  final List<ProductEntity> products;
  final String? errorMessage;
  final String searchQuery;

  const InventoryState({
    this.status = InventoryStatus.initial,
    this.products = const [],
    this.errorMessage,
    this.searchQuery = '',
  });

  InventoryState copyWith({
    InventoryStatus? status,
    List<ProductEntity>? products,
    String? errorMessage,
    String? searchQuery,
  }) {
    return InventoryState(
      status: status ?? this.status,
      products: products ?? this.products,
      errorMessage: errorMessage,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [status, products, errorMessage, searchQuery];
}