import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/sale_entity.dart';
import '../../domain/entities/sale_item_entity.dart';
import '../../domain/repositories/sales_repository.dart';
import 'sales_state.dart';

class SalesCubit extends Cubit<SalesState> {
  final SalesRepository repository;

  SalesCubit({required this.repository}) : super(const SalesState());

  Future<void> loadSales() async {
    emit(state.copyWith(status: SalesStatus.loading));
    try {
      final sales = await repository.getSales();
      emit(state.copyWith(status: SalesStatus.loaded, sales: sales));
    } catch (e) {
      emit(state.copyWith(status: SalesStatus.error, errorMessage: e.toString()));
    }
  }

  Future<void> searchSales(String query) async {
    emit(state.copyWith(searchQuery: query, status: SalesStatus.loading));
    try {
      final sales = await repository.searchSales(query);
      emit(state.copyWith(status: SalesStatus.loaded, sales: sales));
    } catch (e) {
      emit(state.copyWith(status: SalesStatus.error, errorMessage: e.toString()));
    }
  }

  void addToCart(SaleItemEntity item) {
    final currentCart = List<SaleItemEntity>.from(state.cart);
    final index = currentCart.indexWhere((e) => e.productId == item.productId);

    if (index >= 0) {
      final existing = currentCart[index];
      currentCart[index] = SaleItemEntity(
        productId: existing.productId,
        productName: existing.productName,
        quantity: existing.quantity + item.quantity,
        sellingPrice: item.sellingPrice,
        wholesalePrice: item.wholesalePrice,
      );
    } else {
      currentCart.add(item);
    }
    emit(state.copyWith(cart: currentCart));
  }

  void updateCartItemQuantity(int productId, int quantity) {
    if (quantity <= 0) {
      removeFromCart(productId);
      return;
    }
    final currentCart = List<SaleItemEntity>.from(state.cart);
    final index = currentCart.indexWhere((e) => e.productId == productId);
    if (index >= 0) {
      final existing = currentCart[index];
      currentCart[index] = SaleItemEntity(
        productId: existing.productId,
        productName: existing.productName,
        quantity: quantity,
        sellingPrice: existing.sellingPrice,
        wholesalePrice: existing.wholesalePrice,
      );
      emit(state.copyWith(cart: currentCart));
    }
  }

  void removeFromCart(int productId) {
    final currentCart = List<SaleItemEntity>.from(state.cart)
      ..removeWhere((e) => e.productId == productId);
    emit(state.copyWith(cart: currentCart));
  }

  void clearCart() {
    emit(state.copyWith(cart: []));
  }

  Future<bool> completeSale() async {
    if (state.cart.isEmpty) return false;
    emit(state.copyWith(status: SalesStatus.loading));

    try {
      final sale = SaleEntity(
        id: 0,
        date: DateTime.now(),
        totalAmount: state.cartTotalAmount,
        totalProfit: state.cartTotalProfit,
        items: state.cart,
      );

      await repository.executeSale(sale);
      emit(state.copyWith(status: SalesStatus.success, cart: []));
      await loadSales();
      return true;
    } catch (e) {
      emit(state.copyWith(status: SalesStatus.error, errorMessage: e.toString().replaceAll('Exception: ', '')));
      return false;
    }
  }
}