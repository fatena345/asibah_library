import '../entities/purchase_entity.dart';

abstract class PurchasesRepository {
  Future<List<PurchaseEntity>> getPurchases();
  Future<List<PurchaseEntity>> searchPurchases(String query);
  Future<void> executePurchase(PurchaseEntity purchase);
  Future<PurchaseEntity?> getPurchaseById(int id);
}