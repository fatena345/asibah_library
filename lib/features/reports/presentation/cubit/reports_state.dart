import 'package:equatable/equatable.dart';
import '../../../inventory/domain/entities/product_entity.dart';

enum ReportPeriod { today, thisWeek, thisMonth, allTime }

class TopSellingItem extends Equatable {
  final String productName;
  final int totalSold;
  final double totalRevenue;

  const TopSellingItem({
    required this.productName,
    required this.totalSold,
    required this.totalRevenue,
  });

  @override
  List<Object?> get props => [productName, totalSold, totalRevenue];
}

class ReportsState extends Equatable {
  final bool isLoading;
  final ReportPeriod period;
  final int totalProducts;
  final int totalStockQuantity;
  final double totalStockValue;
  final double totalSales;
  final double totalPurchases;
  final double totalProfit;
  final List<ProductEntity> lowStockProducts;
  final List<TopSellingItem> topSellingProducts;
  final String searchQuery;

  const ReportsState({
    this.isLoading = false,
    this.period = ReportPeriod.thisMonth,
    this.totalProducts = 0,
    this.totalStockQuantity = 0,
    this.totalStockValue = 0.0,
    this.totalSales = 0.0,
    this.totalPurchases = 0.0,
    this.totalProfit = 0.0,
    this.lowStockProducts = const [],
    this.topSellingProducts = const [],
    this.searchQuery = '',
  });

  ReportsState copyWith({
    bool? isLoading,
    ReportPeriod? period,
    int? totalProducts,
    int? totalStockQuantity,
    double? totalStockValue,
    double? totalSales,
    double? totalPurchases,
    double? totalProfit,
    List<ProductEntity>? lowStockProducts,
    List<TopSellingItem>? topSellingProducts,
    String? searchQuery,
  }) {
    return ReportsState(
      isLoading: isLoading ?? this.isLoading,
      period: period ?? this.period,
      totalProducts: totalProducts ?? this.totalProducts,
      totalStockQuantity: totalStockQuantity ?? this.totalStockQuantity,
      totalStockValue: totalStockValue ?? this.totalStockValue,
      totalSales: totalSales ?? this.totalSales,
      totalPurchases: totalPurchases ?? this.totalPurchases,
      totalProfit: totalProfit ?? this.totalProfit,
      lowStockProducts: lowStockProducts ?? this.lowStockProducts,
      topSellingProducts: topSellingProducts ?? this.topSellingProducts,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [
    isLoading,
    period,
    totalProducts,
    totalStockQuantity,
    totalStockValue,
    totalSales,
    totalPurchases,
    totalProfit,
    lowStockProducts,
    topSellingProducts,
    searchQuery,
  ];
}