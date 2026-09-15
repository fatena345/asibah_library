import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../inventory/domain/repositories/inventory_repository.dart';
import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final InventoryRepository repository;

  HomeCubit({required this.repository}) : super(const HomeState());

  Future<void> loadDashboardData() async {
    emit(state.copyWith(isLoading: true));
    try {
      final products = await repository.getProducts();

      final totalCount = products.length;
      final totalStockValue = products.fold<double>(
        0.0,
        (sum, item) => sum + (item.wholesalePrice * item.quantity),
      );
      final lowStockList = products.where((item) => item.isLowStock).toList();

      emit(state.copyWith(
        isLoading: false,
        totalCount: totalCount,
        totalStockValue: totalStockValue,
        lowStockCount: lowStockList.length,
        lowStockProducts: lowStockList,
      ));
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }
}