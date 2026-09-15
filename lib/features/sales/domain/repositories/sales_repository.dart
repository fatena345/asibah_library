import '../entities/sale_entity.dart';

abstract class SalesRepository {
  Future<List<SaleEntity>> getSales();
  Future<List<SaleEntity>> searchSales(String query);
  Future<void> executeSale(SaleEntity sale);
  Future<SaleEntity?> getSaleById(int id);
}