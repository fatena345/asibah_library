import 'package:get_it/get_it.dart';
import '../../features/purchases/data/datasources/purchases_repository_impl.dart';
import 'isar_service.dart';
import '../../features/inventory/data/datasources/inventory_local_datasource.dart';
import '../../features/inventory/data/repositories/inventory_repository_impl.dart';
import '../../features/inventory/domain/repositories/inventory_repository.dart';
import '../../features/inventory/presentation/cubit/inventory_cubit.dart';
import '../../features/home/presentation/cubit/home_cubit.dart';

import '../../features/sales/data/datasources/sales_local_datasource.dart';
import '../../features/sales/data/repositories/sales_repository_impl.dart';
import '../../features/sales/domain/repositories/sales_repository.dart';
import '../../features/sales/presentation/cubit/sales_cubit.dart';

import '../../features/purchases/data/datasources/purchases_local_datasource.dart';

import '../../features/purchases/domain/repositories/purchases_repository.dart';
import '../../features/purchases/presentation/cubit/purchases_cubit.dart';

import '../../features/reports/presentation/cubit/reports_cubit.dart';

final sl = GetIt.instance;

void setupServiceLocator() {
  // 1. Data sources
  sl.registerLazySingleton<InventoryLocalDataSource>(
        () => InventoryLocalDataSourceImpl(isar: IsarService.isar),
  );
  sl.registerLazySingleton<SalesLocalDataSource>(
        () => SalesLocalDataSourceImpl(isar: IsarService.isar),
  );
  sl.registerLazySingleton<PurchasesLocalDataSource>(
        () => PurchasesLocalDataSourceImpl(isar: IsarService.isar),
  );

  // 2. Repositories
  sl.registerLazySingleton<InventoryRepository>(
        () => InventoryRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton<SalesRepository>(
        () => SalesRepositoryImpl(localDataSource: sl()),
  );
  sl.registerLazySingleton<PurchasesRepository>(
        () => PurchasesRepositoryImpl(localDataSource: sl()),
  );

  // 3. Cubits
  sl.registerFactory<InventoryCubit>(() => InventoryCubit(repository: sl()));
  sl.registerFactory<HomeCubit>(() => HomeCubit(repository: sl()));
  sl.registerFactory<SalesCubit>(() => SalesCubit(repository: sl()));
  sl.registerFactory<PurchasesCubit>(() => PurchasesCubit(repository: sl()));
  sl.registerFactory<ReportsCubit>(
        () => ReportsCubit(
      inventoryRepository: sl(),
      salesRepository: sl(),
      purchasesRepository: sl(),
    ),
  );
}