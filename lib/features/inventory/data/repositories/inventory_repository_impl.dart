import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/inventory_repository.dart';
import '../datasources/inventory_local_datasource.dart';
import '../models/product_model.dart';

class InventoryRepositoryImpl implements InventoryRepository {
  final InventoryLocalDataSource localDataSource;

  InventoryRepositoryImpl({required this.localDataSource});

  @override
  Future<List<ProductEntity>> getProducts() async {
    final models = await localDataSource.getAllProducts();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<ProductEntity>> searchProducts(String query) async {
    final models = await localDataSource.searchProducts(query);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<ProductEntity?> getProductById(int id) async {
    final model = await localDataSource.getProductById(id);
    return model?.toEntity();
  }

  @override
  Future<void> addProduct(ProductEntity product) async {
    await localDataSource.addProduct(ProductModel.fromEntity(product));
  }

  @override
  Future<void> updateProduct(ProductEntity product) async {
    await localDataSource.updateProduct(ProductModel.fromEntity(product));
  }

  @override
  Future<void> deleteProduct(int id) async {
    await localDataSource.deleteProduct(id);
  }
}