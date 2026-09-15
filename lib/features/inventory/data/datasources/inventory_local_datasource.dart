
import 'package:isar_community/isar.dart';

import '../models/product_model.dart';

abstract class InventoryLocalDataSource {
  Future<List<ProductModel>> getAllProducts();
  Future<List<ProductModel>> searchProducts(String query);
  Future<ProductModel?> getProductById(int id);
  Future<void> addProduct(ProductModel product);
  Future<void> updateProduct(ProductModel product);
  Future<void> deleteProduct(int id);
}

class InventoryLocalDataSourceImpl implements InventoryLocalDataSource {
  final Isar isar;

  InventoryLocalDataSourceImpl({required this.isar});

  @override
  Future<List<ProductModel>> getAllProducts() async {
    return await isar.productModels.where().sortByCreatedAtDesc().findAll();
  }

  @override
  Future<List<ProductModel>> searchProducts(String query) async {
    if (query.trim().isEmpty) {
      return getAllProducts();
    }
    return await isar.productModels
        .filter()
        .nameContains(query, caseSensitive: false)
        .or()
        .categoryContains(query, caseSensitive: false)
        .sortByCreatedAtDesc()
        .findAll();
  }

  @override
  Future<ProductModel?> getProductById(int id) async {
    return await isar.productModels.get(id);
  }

  @override
  Future<void> addProduct(ProductModel product) async {
    await isar.writeTxn(() async {
      await isar.productModels.put(product);
    });
  }

  @override
  Future<void> updateProduct(ProductModel product) async {
    await isar.writeTxn(() async {
      await isar.productModels.put(product);
    });
  }

  @override
  Future<void> deleteProduct(int id) async {
    await isar.writeTxn(() async {
      await isar.productModels.delete(id);
    });
  }
}