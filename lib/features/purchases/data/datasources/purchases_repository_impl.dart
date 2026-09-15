import '../../domain/entities/purchase_entity.dart';
import '../../domain/repositories/purchases_repository.dart';
import '../datasources/purchases_local_datasource.dart';
import '../models/purchase_model.dart';

class PurchasesRepositoryImpl implements PurchasesRepository {
  final PurchasesLocalDataSource localDataSource;

  PurchasesRepositoryImpl({required this.localDataSource});

  @override
  Future<List<PurchaseEntity>> getPurchases() async {
    final models = await localDataSource.getAllPurchases();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<List<PurchaseEntity>> searchPurchases(String query) async {
    final models = await localDataSource.searchPurchases(query);
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<void> executePurchase(PurchaseEntity purchase) async {
    await localDataSource.executePurchase(PurchaseModel.fromEntity(purchase));
  }

  @override
  Future<PurchaseEntity?> getPurchaseById(int id) async {
    final model = await localDataSource.getPurchaseById(id);
    return model?.toEntity();
  }
}