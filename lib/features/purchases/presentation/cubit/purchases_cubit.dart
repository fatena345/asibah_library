import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/purchase_entity.dart';
import '../../domain/entities/purchase_item_entity.dart';
import '../../domain/repositories/purchases_repository.dart';
import 'purchases_state.dart';

class PurchasesCubit extends Cubit<PurchasesState> {
  final PurchasesRepository repository;

  PurchasesCubit({required this.repository}) : super(const PurchasesState());

  Future<void> loadPurchases() async {
    emit(state.copyWith(status: PurchasesStatus.loading));
    try {
      final purchases = await repository.getPurchases();
      emit(state.copyWith(status: PurchasesStatus.loaded, purchases: purchases));
    } catch (e) {
      emit(state.copyWith(status: PurchasesStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> searchPurchases(String query) async {
    emit(state.copyWith(searchQuery: query, status: PurchasesStatus.loading));
    try {
      final purchases = await repository.searchPurchases(query);
      emit(state.copyWith(status: PurchasesStatus.loaded, purchases: purchases));
    } catch (e) {
      emit(state.copyWith(status: PurchasesStatus.error, errorMessage: e.toString()));
    }
  }

  void addItem(PurchaseItemEntity item) {
    final list = List<PurchaseItemEntity>.from(state.currentItems);
    final index = list.indexWhere((e) => e.productId == item.productId);

    if (index >= 0) {
      final existing = list[index];
      list[index] = PurchaseItemEntity(
        productId: item.productId,
        productName: item.productName,
        quantity: existing.quantity + item.quantity,
        wholesalePrice: item.wholesalePrice,
      );
    } else {
      list.add(item);
    }
    emit(state.copyWith(currentItems: list));
  }

  void removeItem(int productId) {
    final list = List<PurchaseItemEntity>.from(state.currentItems)
      ..removeWhere((e) => e.productId == productId);
    emit(state.copyWith(currentItems: list));
  }

  void clearItems() {
    emit(state.copyWith(currentItems: []));
  }

  Future<bool> completePurchase() async {
    if (state.currentItems.isEmpty) return false;
    emit(state.copyWith(status: PurchasesStatus.loading));

    try {
      final purchase = PurchaseEntity(
        id: 0,
        date: DateTime.now(),
        totalAmount: state.totalAmount,
        items: state.currentItems,
      );

      await repository.executePurchase(purchase);
      emit(state.copyWith(status: PurchasesStatus.success, currentItems: []));
      await loadPurchases();
      return true;
    } catch (e) {
      emit(state.copyWith(status: PurchasesStatus.error, errorMessage: e.toString()));
      return false;
    }
  }
}