import 'package:isar_community/isar.dart';
import '../../domain/entities/purchase_entity.dart';
import '../../domain/entities/purchase_item_entity.dart';

part 'purchase_model.g.dart';

@embedded
class PurchaseItemModel {
  late int productId;
  late String productName;
  late int quantity;
  late double wholesalePrice;

  PurchaseItemModel();

  factory PurchaseItemModel.fromEntity(PurchaseItemEntity entity) {
    return PurchaseItemModel()
      ..productId = entity.productId
      ..productName = entity.productName
      ..quantity = entity.quantity
      ..wholesalePrice = entity.wholesalePrice;
  }

  PurchaseItemEntity toEntity() {
    return PurchaseItemEntity(
      productId: productId,
      productName: productName,
      quantity: quantity,
      wholesalePrice: wholesalePrice,
    );
  }
}

@collection
class PurchaseModel {
  Id id = Isar.autoIncrement;

  @Index()
  late DateTime date;

  late double totalAmount;

  List<PurchaseItemModel> items = [];

  PurchaseModel();

  factory PurchaseModel.fromEntity(PurchaseEntity entity) {
    final model = PurchaseModel()
      ..date = entity.date
      ..totalAmount = entity.totalAmount
      ..items = entity.items.map((i) => PurchaseItemModel.fromEntity(i)).toList();

    if (entity.id != 0) {
      model.id = entity.id;
    }
    return model;
  }

  PurchaseEntity toEntity() {
    return PurchaseEntity(
      id: id,
      date: date,
      totalAmount: totalAmount,
      items: items.map((i) => i.toEntity()).toList(),
    );
  }
}