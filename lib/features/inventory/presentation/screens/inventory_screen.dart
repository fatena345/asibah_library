import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_app_bar_curve.dart';
import '../../../../core/router/app_routes.dart';
import '../cubit/inventory_cubit.dart';
import '../cubit/inventory_state.dart';
import '../widgets/empty_inventory_view.dart';
import '../widgets/product_card.dart';

class InventoryScreen extends StatefulWidget {
  const InventoryScreen({super.key});

  @override
  State<InventoryScreen> createState() => _InventoryScreenState();
}

class _InventoryScreenState extends State<InventoryScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<InventoryCubit>().loadProducts();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBarCurve(
        title: AppStrings.inventoryTitle,
        expandedHeight: 145,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline, color: Colors.white),
            onPressed: () {
              const AddProductRoute().push(context);
            },
          ),
        ],
        bottomContent: Container(
          height: 44.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: TextField(
            controller: _searchController,
            onChanged: (val) {
              context.read<InventoryCubit>().searchProducts(val);
            },
            decoration: InputDecoration(
              hintText: AppStrings.searchPlaceholder,
              hintStyle: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
              prefixIcon: Icon(Icons.search, color: AppColors.primary, size: 20.sp),
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.clear, size: 18),
                      onPressed: () {
                        _searchController.clear();
                        context.read<InventoryCubit>().searchProducts('');
                      },
                    )
                  : null,
              contentPadding: EdgeInsets.symmetric(vertical: 8.h),
              border: InputBorder.none,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ),
        ),
      ),
      body: BlocBuilder<InventoryCubit, InventoryState>(
        builder: (context, state) {
          if (state.status == InventoryStatus.loading && state.products.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.products.isEmpty) {
            return EmptyInventoryView(
              onAddProduct: () => const AddProductRoute().push(context),
            );
          }

          return RefreshIndicator(
            onRefresh: () => context.read<InventoryCubit>().loadProducts(),
            child: ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 12.h),
              itemCount: state.products.length,
              itemBuilder: (context, index) {
                final product = state.products[index];
                return ProductCard(
                  product: product,
                  onTap: () {
                    ProductDetailsRoute($extra: product).push(context);
                  },
                );
              },
            ),
          );
        },
      ),
    );
  }
}