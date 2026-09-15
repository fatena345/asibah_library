
import 'package:isar_community/isar.dart';
import '../../domain/entities/product_entity.dart';

part 'product_model.g.dart';

@collection
class ProductModel {
  Id id = Isar.autoIncrement;

  @Index(type: IndexType.value)
  late String name;

  @Index(type: IndexType.value)
  late String category;

  late double wholesalePrice;
  late double sellingPrice;
  late int quantity;
  late int alertQuantity;
  late DateTime createdAt;

  ProductModel();

  factory ProductModel.fromEntity(ProductEntity entity) {
    final model = ProductModel()
      ..name = entity.name
      ..category = entity.category
      ..wholesalePrice = entity.wholesalePrice
      ..sellingPrice = entity.sellingPrice
      ..quantity = entity.quantity
      ..alertQuantity = entity.alertQuantity
      ..createdAt = entity.createdAt;

    if (entity.id != 0) {
      model.id = entity.id;
    }
    return model;
  }

  ProductEntity toEntity() {
    return ProductEntity(
      id: id,
      name: name,
      category: category,
      wholesalePrice: wholesalePrice,
      sellingPrice: sellingPrice,
      quantity: quantity,
      alertQuantity: alertQuantity,
      createdAt: createdAt,
    );
  }
}