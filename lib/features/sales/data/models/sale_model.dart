import 'package:isar_community/isar.dart';
import '../../domain/entities/sale_entity.dart';
import '../../domain/entities/sale_item_entity.dart';

part 'sale_model.g.dart';

@embedded
class SaleItemModel {
  late int productId;
  late String productName;
  late int quantity;
  late double sellingPrice;
  late double wholesalePrice;

  SaleItemModel();

  factory SaleItemModel.fromEntity(SaleItemEntity entity) {
    return SaleItemModel()
      ..productId = entity.productId
      ..productName = entity.productName
      ..quantity = entity.quantity
      ..sellingPrice = entity.sellingPrice
      ..wholesalePrice = entity.wholesalePrice;
  }

  SaleItemEntity toEntity() {
    return SaleItemEntity(
      productId: productId,
      productName: productName,
      quantity: quantity,
      sellingPrice: sellingPrice,
      wholesalePrice: wholesalePrice,
    );
  }
}

@collection
class SaleModel {
  Id id = Isar.autoIncrement;

  @Index()
  late DateTime date;

  late double totalAmount;
  late double totalProfit;

  List<SaleItemModel> items = [];

  SaleModel();

  factory SaleModel.fromEntity(SaleEntity entity) {
    final model = SaleModel()
      ..date = entity.date
      ..totalAmount = entity.totalAmount
      ..totalProfit = entity.totalProfit
      ..items = entity.items.map((i) => SaleItemModel.fromEntity(i)).toList();

    if (entity.id != 0) {
      model.id = entity.id;
    }
    return model;
  }

  SaleEntity toEntity() {
    return SaleEntity(
      id: id,
      date: date,
      totalAmount: totalAmount,
      totalProfit: totalProfit,
      items: items.map((i) => i.toEntity()).toList(),
    );
  }
}