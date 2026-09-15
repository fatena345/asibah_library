import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../inventory/domain/repositories/inventory_repository.dart';
import '../../../sales/domain/repositories/sales_repository.dart';
import '../../../purchases/domain/repositories/purchases_repository.dart';
import 'reports_state.dart';

class ReportsCubit extends Cubit<ReportsState> {
  final InventoryRepository inventoryRepository;
  final SalesRepository salesRepository;
  final PurchasesRepository purchasesRepository;

  ReportsCubit({
    required this.inventoryRepository,
    required this.salesRepository,
    required this.purchasesRepository,
  }) : super(const ReportsState());

  void changePeriod(ReportPeriod period) {
    emit(state.copyWith(period: period));
    loadReportsData();
  }

  void search(String query) {
    emit(state.copyWith(searchQuery: query));
  }

  Future<void> loadReportsData() async {
    emit(state.copyWith(isLoading: true));
    try {
      final products = await inventoryRepository.getProducts();
      final allSales = await salesRepository.getSales();
      final allPurchases = await purchasesRepository.getPurchases();

      final now = DateTime.now();
      DateTime startDate;

      switch (state.period) {
        case ReportPeriod.today:
          startDate = DateTime(now.year, now.month, now.day);
          break;
        case ReportPeriod.thisWeek:
          startDate = now.subtract(Duration(days: now.weekday - 1));
          startDate = DateTime(startDate.year, startDate.month, startDate.day);
          break;
        case ReportPeriod.thisMonth:
          startDate = DateTime(now.year, now.month, 1);
          break;
        case ReportPeriod.allTime:
          startDate = DateTime(2000);
          break;
      }

      final filteredSales = allSales.where((s) => s.date.isAfter(startDate)).toList();
      final filteredPurchases = allPurchases.where((p) => p.date.isAfter(startDate)).toList();

      // حسابات المخزون
      final totalProducts = products.length;
      final totalStockQuantity = products.fold<int>(0, (sum, p) => sum + p.quantity);
      final totalStockValue = products.fold<double>(0.0, (sum, p) => sum + (p.quantity * p.wholesalePrice));
      final lowStockList = products.where((p) => p.isLowStock).toList();

      // حسابات المبيعات والأرباح
      final totalSales = filteredSales.fold<double>(0.0, (sum, s) => sum + s.totalAmount);
      final totalProfit = filteredSales.fold<double>(0.0, (sum, s) => sum + s.totalProfit);
      final totalPurchases = filteredPurchases.fold<double>(0.0, (sum, p) => sum + p.totalAmount);

      // الأصناف الأكثر مبيعاً
      final Map<String, List<num>> productSalesMap = {}; // name -> [quantity, revenue]
      for (final s in filteredSales) {
        for (final item in s.items) {
          if (!productSalesMap.containsKey(item.productName)) {
            productSalesMap[item.productName] = [0, 0.0];
          }
          productSalesMap[item.productName]![0] += item.quantity;
          productSalesMap[item.productName]![1] += item.subtotal;
        }
      }

      final topSelling = productSalesMap.entries.map((entry) {
        return TopSellingItem(
          productName: entry.key,
          totalSold: entry.value[0].toInt(),
          totalRevenue: entry.value[1].toDouble(),
        );
      }).toList()
        ..sort((a, b) => b.totalSold.compareTo(a.totalSold));

      emit(state.copyWith(
        isLoading: false,
        totalProducts: totalProducts,
        totalStockQuantity: totalStockQuantity,
        totalStockValue: totalStockValue,
        totalSales: totalSales,
        totalPurchases: totalPurchases,
        totalProfit: totalProfit,
        lowStockProducts: lowStockList,
        topSellingProducts: topSelling,
      ));
    } catch (_) {
      emit(state.copyWith(isLoading: false));
    }
  }
}