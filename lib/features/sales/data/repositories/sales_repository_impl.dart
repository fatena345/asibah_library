import '../../domain/entities/sale_entity.dart';
import '../../domain/repositories/sales_repository.dart';
import '../datasources/sales_local_datasource.dart';
import '../models/sale_model.dart';

class SalesRepositoryImpl implements SalesRepository {
  final SalesLocalDataSource localDataSource;

  SalesRepositoryImpl({required this.localDataSource});

  @override
  Future<List<SaleEntity>> getSales() async {
    final models = await localDataSource.getAllSales();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<SaleEntity>> searchSales(String query) async {
    final models = await localDataSource.searchSales(query);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> executeSale(SaleEntity sale) async {
    await localDataSource.executeSale(SaleModel.fromEntity(sale));
  }

  @override
  Future<SaleEntity?> getSaleById(int id) async {
    final model = await localDataSource.getSaleById(id);
    return model?.toEntity();
  }
}