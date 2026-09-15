import 'package:isar_community/isar.dart';
import '../models/sale_model.dart';
import '../../../inventory/data/models/product_model.dart';

abstract class SalesLocalDataSource {
  Future<List<SaleModel>> getAllSales();
  Future<List<SaleModel>> searchSales(String query);
  Future<void> executeSale(SaleModel sale);
  Future<SaleModel?> getSaleById(int id);
}

class SalesLocalDataSourceImpl implements SalesLocalDataSource {
  final Isar isar;

  SalesLocalDataSourceImpl({required this.isar});

  @override
  Future<List<SaleModel>> getAllSales() async {
    return await isar.saleModels.where().sortByDateDesc().findAll();
  }

  @override
  Future<List<SaleModel>> searchSales(String query) async {
    if (query.trim().isEmpty) return getAllSales();
    final all = await getAllSales();
    return all.where((s) =>
    s.id.toString().contains(query) ||
        s.items.any((item) => item.productName.toLowerCase().contains(query.toLowerCase()))
    ).toList();
  }

  @override
  Future<void> executeSale(SaleModel sale) async {
    await isar.writeTxn(() async {
      // 1. التحقق من المخزون وإنقاص الكمية لكل صنف
      for (final item in sale.items) {
        final product = await isar.productModels.get(item.productId);
        if (product == null) {
          throw Exception('المنتج ${item.productName} غير متوفر في المخزون');
        }
        if (product.quantity < item.quantity) {
          throw Exception('الكمية المطلوبة من ${product.name} أكبر من الكمية المتوفرة (${product.quantity})');
        }
        product.quantity -= item.quantity;
        await isar.productModels.put(product);
      }

      // 2. تسجيل الفاتورة
      await isar.saleModels.put(sale);
    });
  }

  @override
  Future<SaleModel?> getSaleById(int id) async {
    return await isar.saleModels.get(id);
  }
}