import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/inventory_repository.dart';
import 'inventory_state.dart';

class InventoryCubit extends Cubit<InventoryState> {
  final InventoryRepository repository;

  InventoryCubit({required this.repository}) : super(const InventoryState());

  Future<void> loadProducts() async {
    emit(state.copyWith(status: InventoryStatus.loading));
    try {
      final products = await repository.getProducts();
      emit(state.copyWith(status: InventoryStatus.loaded, products: products));
    } catch (e) {
      emit(state.copyWith(status: InventoryStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> searchProducts(String query) async {
    emit(state.copyWith(searchQuery: query, status: InventoryStatus.loading));
    try {
      final products = await repository.searchProducts(query);
      emit(state.copyWith(status: InventoryStatus.loaded, products: products));
    } catch (e) {
      emit(state.copyWith(status: InventoryStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> addProduct(ProductEntity product) async {
    emit(state.copyWith(status: InventoryStatus.loading));
    try {
      await repository.addProduct(product);
      await loadProducts();
      emit(state.copyWith(status: InventoryStatus.success));
    } catch (e) {
      emit(state.copyWith(status: InventoryStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> updateProduct(ProductEntity product) async {
    emit(state.copyWith(status: InventoryStatus.loading));
    try {
      await repository.updateProduct(product);
      await loadProducts();
      emit(state.copyWith(status: InventoryStatus.success));
    } catch (e) {
      emit(state.copyWith(status: InventoryStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> deleteProduct(int id) async {
    emit(state.copyWith(status: InventoryStatus.loading));
    try {
      await repository.deleteProduct(id);
      await loadProducts();
      emit(state.copyWith(status: InventoryStatus.success));
    } catch (e) {
      emit(state.copyWith(status: InventoryStatus.error, errorMessage: e.toString()));
    }
  }
}