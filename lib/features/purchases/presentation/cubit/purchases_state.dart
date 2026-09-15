import 'package:equatable/equatable.dart';
import '../../domain/entities/purchase_entity.dart';
import '../../domain/entities/purchase_item_entity.dart';

enum PurchasesStatus { initial, loading, loaded, success, error }

class PurchasesState extends Equatable {
  final PurchasesStatus status;
  final List<PurchaseEntity> purchases;
  final List<PurchaseItemEntity> currentItems;
  final String? errorMessage;
  final String searchQuery;

  const PurchasesState({
    this.status = PurchasesStatus.initial,
    this.purchases = const [],
    this.currentItems = const [],
    this.errorMessage,
    this.searchQuery = '',
  });

  double get totalAmount => currentItems.fold(0.0, (sum, item) => sum + item.subtotal);
  int get totalItemsCount => currentItems.fold(0, (sum, item) => sum + item.quantity);

  PurchasesState copyWith({
    PurchasesStatus? status,
    List<PurchaseEntity>? purchases,
    List<PurchaseItemEntity>? currentItems,
    String? errorMessage,
    String? searchQuery,
  }) {
    return PurchasesState(
      status: status ?? this.status,
      purchases: purchases ?? this.purchases,
      currentItems: currentItems ?? this.currentItems,
      errorMessage: errorMessage,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [status, purchases, currentItems, errorMessage, searchQuery];
}