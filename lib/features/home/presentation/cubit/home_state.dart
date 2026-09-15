import 'package:equatable/equatable.dart';
import '../../../inventory/domain/entities/product_entity.dart';

class HomeState extends Equatable {
  final bool isLoading;
  final int totalCount;
  final double totalStockValue;
  final int lowStockCount;
  final List<ProductEntity> lowStockProducts;

  const HomeState({
    this.isLoading = false,
    this.totalCount = 0,
    this.totalStockValue = 0.0,
    this.lowStockCount = 0,
    this.lowStockProducts = const [],
  });

  HomeState copyWith({
    bool? isLoading,
    int? totalCount,
    double? totalStockValue,
    int? lowStockCount,
    List<ProductEntity>? lowStockProducts,
  }) {
    return HomeState(
      isLoading: isLoading ?? this.isLoading,
      totalCount: totalCount ?? this.totalCount,
      totalStockValue: totalStockValue ?? this.totalStockValue,
      lowStockCount: lowStockCount ?? this.lowStockCount,
      lowStockProducts: lowStockProducts ?? this.lowStockProducts,
    );
  }

  @override
  List<Object?> get props => [isLoading, totalCount, totalStockValue, lowStockCount, lowStockProducts];
}