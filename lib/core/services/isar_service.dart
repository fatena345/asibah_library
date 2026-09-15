import 'package:isar_community/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../../features/inventory/data/models/product_model.dart';
import '../../features/sales/data/models/sale_model.dart';
import '../../features/purchases/data/models/purchase_model.dart';

class IsarService {
  static late Isar isar;

  static Future<void> init() async {
    final dir = await getApplicationDocumentsDirectory();
    isar = await Isar.open(
      [
        ProductModelSchema,
        SaleModelSchema,
        PurchaseModelSchema,
      ],
      directory: dir.path,
      name: 'al_osayba_store_db',
    );
  }
}