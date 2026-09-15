import 'package:isar_community/isar.dart';
import '../models/purchase_model.dart';
import '../../../inventory/data/models/product_model.dart';

abstract class PurchasesLocalDataSource {
  Future<List<PurchaseModel>> getAllPurchases();
  Future<List<PurchaseModel>> searchPurchases(String query);
  Future<void> executePurchase(PurchaseModel purchase);
  Future<PurchaseModel?> getPurchaseById(int id);
}

class PurchasesLocalDataSourceImpl implements PurchasesLocalDataSource {
  final Isar isar;

  PurchasesLocalDataSourceImpl({required this.isar});

  @override
  Future<List<PurchaseModel>> getAllPurchases() async {
    return await isar.purchaseModels.where().sortByDateDesc().findAll();
  }

  @override
  Future<List<PurchaseModel>> searchPurchases(String query) async {
    if (query.trim().isEmpty) return getAllPurchases();
    final all = await getAllPurchases();
    return all.where((p) =>
    p.id.toString().contains(query) ||
        p.items.any((item) => item.productName.toLowerCase().contains(query.toLowerCase()))
    ).toList();
  }

  @override
  Future<void> executePurchase(PurchaseModel purchase) async {
    await isar.writeTxn(() async {
      // 1. زيادة كمية المخزون وتحديث سعر الجملة إذا لزم الأمر
      for (final item in purchase.items) {
        final product = await isar.productModels.get(item.productId);
        if (product != null) {
          product.quantity += item.quantity;
          product.wholesalePrice = item.wholesalePrice;
          await isar.productModels.put(product);
        }
      }

      // 2. تسجيل الفاتورة
      await isar.purchaseModels.put(purchase);
    });
  }

  @override
  Future<PurchaseModel?> getPurchaseById(int id) async {
    return await isar.purchaseModels.get(id);
  }
}