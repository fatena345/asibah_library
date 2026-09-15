import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../features/splash/presentation/screens/splash_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/inventory/presentation/screens/inventory_screen.dart';
import '../../features/inventory/presentation/screens/add_product_screen.dart';
import '../../features/inventory/presentation/screens/edit_product_screen.dart';
import '../../features/inventory/presentation/screens/product_details_screen.dart';
import '../../features/inventory/domain/entities/product_entity.dart';
import '../../features/sales/presentation/screens/sales_screen.dart';
import '../../features/sales/presentation/screens/new_sale_screen.dart';
import '../../features/sales/presentation/screens/sale_details_screen.dart';
import '../../features/sales/domain/entities/sale_entity.dart';
import '../../features/purchases/presentation/screens/purchases_screen.dart';
import '../../features/purchases/presentation/screens/new_purchase_screen.dart';
import '../../features/purchases/presentation/screens/purchase_details_screen.dart';
import '../../features/purchases/domain/entities/purchase_entity.dart';
import '../../features/reports/presentation/screens/reports_screen.dart';
import '../widgets/scaffold_with_bottom_nav.dart';

part 'app_routes.g.dart';

@TypedGoRoute<SplashRoute>(path: '/')
class SplashRoute extends GoRouteData with $SplashRoute {
  const SplashRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const SplashScreen();
}

@TypedShellRoute<MainShellRoute>(
  routes: <TypedRoute<RouteData>>[
    TypedGoRoute<HomeRoute>(path: '/home'),
    TypedGoRoute<InventoryRoute>(
      path: '/inventory',
      routes: [
        TypedGoRoute<AddProductRoute>(path: 'add'),
        TypedGoRoute<ProductDetailsRoute>(path: 'details'),
        TypedGoRoute<EditProductRoute>(path: 'edit'),
      ],
    ),
    TypedGoRoute<SalesRoute>(
      path: '/sales',
      routes: [
        TypedGoRoute<NewSaleRoute>(path: 'new'),
        TypedGoRoute<SaleDetailsRoute>(path: 'details'),
      ],
    ),
    TypedGoRoute<PurchasesRoute>(
      path: '/purchases',
      routes: [
        TypedGoRoute<NewPurchaseRoute>(path: 'new'),
        TypedGoRoute<PurchaseDetailsRoute>(path: 'details'),
      ],
    ),
    TypedGoRoute<ReportsRoute>(path: '/reports'),
  ],
)
class MainShellRoute extends ShellRouteData {
  const MainShellRoute();

  @override
  Widget builder(BuildContext context, GoRouterState state, Widget navigator) {
    return ScaffoldWithBottomNav(child: navigator);
  }
}

class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const HomeScreen();
}

class InventoryRoute extends GoRouteData with $InventoryRoute {
  const InventoryRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const InventoryScreen();
}

class AddProductRoute extends GoRouteData with $AddProductRoute{
  const AddProductRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const AddProductScreen();
}

class ProductDetailsRoute extends GoRouteData with $ProductDetailsRoute{
  final $extra;
  const ProductDetailsRoute({this.$extra});
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return ProductDetailsScreen(product: $extra as ProductEntity);
  }
}

class EditProductRoute extends GoRouteData with $EditProductRoute{
  final $extra;
  const EditProductRoute({this.$extra});
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return EditProductScreen(product: $extra as ProductEntity);
  }
}

class SalesRoute extends GoRouteData with $SalesRoute{
  const SalesRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const SalesScreen();
}

class NewSaleRoute extends GoRouteData with $NewSaleRoute{
  const NewSaleRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const NewSaleScreen();
}

class SaleDetailsRoute extends GoRouteData with $SaleDetailsRoute{
  final $extra;
  const SaleDetailsRoute({this.$extra});
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return SaleDetailsScreen(sale: $extra as SaleEntity);
  }
}

class PurchasesRoute extends GoRouteData with $PurchasesRoute {
  const PurchasesRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const PurchasesScreen();
}

class NewPurchaseRoute extends GoRouteData with $NewPurchaseRoute{
  const NewPurchaseRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const NewPurchaseScreen();
}

class PurchaseDetailsRoute extends GoRouteData with $PurchaseDetailsRoute{
  final $extra;
  const PurchaseDetailsRoute({this.$extra});
  @override
  Widget build(BuildContext context, GoRouterState state) {
    return PurchaseDetailsScreen(purchase: $extra as PurchaseEntity);
  }
}

class ReportsRoute extends GoRouteData with $ReportsRoute{
  const ReportsRoute();
  @override
  Widget build(BuildContext context, GoRouterState state) => const ReportsScreen();
}