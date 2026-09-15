import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/custom_app_bar_curve.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../inventory/presentation/cubit/inventory_cubit.dart';
import '../../../inventory/presentation/cubit/inventory_state.dart';
import '../../../home/presentation/cubit/home_cubit.dart';
import '../../domain/entities/sale_item_entity.dart';
import '../cubit/sales_cubit.dart';
import '../cubit/sales_state.dart';

class NewSaleScreen extends StatefulWidget {
  const NewSaleScreen({super.key});

  @override
  State<NewSaleScreen> createState() => _NewSaleScreenState();
}

class _NewSaleScreenState extends State<NewSaleScreen> {
  @override
  void initState() {
    super.initState();
    context.read<InventoryCubit>().loadProducts();
    context.read<SalesCubit>().clearCart();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBarCurve(
        title: 'عملية بيع جديدة',
        leading: IconButton(
          icon: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: BlocConsumer<SalesCubit, SalesState>(
        listener: (context, state) {
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage!), backgroundColor: AppColors.error),
            );
          }
        },
        builder: (context, salesState) {
          return Column(
            children: [
              Expanded(
                flex: 5,
                child: BlocBuilder<InventoryCubit, InventoryState>(
                  builder: (context, invState) {
                    if (invState.status == InventoryStatus.loading) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (invState.products.isEmpty) {
                      return const Center(child: Text('لا توجد منتجات في المخزون للبيع'));
                    }
                    return ListView.separated(
                      padding: EdgeInsets.all(12.r),
                      itemCount: invState.products.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (context, index) {
                        final product = invState.products[index];
                        final cartItem = salesState.cart.firstWhere(
                              (c) => c.productId == product.id,
                          orElse: () => SaleItemEntity(
                            productId: product.id,
                            productName: product.name,
                            quantity: 0,
                            sellingPrice: product.sellingPrice,
                            wholesalePrice: product.wholesalePrice,
                          ),
                        );

                        return Container(
                          padding: EdgeInsets.all(12.r),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(
                              color: cartItem.quantity > 0 ? AppColors.primary : AppColors.border,
                              width: cartItem.quantity > 0 ? 1.5 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      product.name,
                                      style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold),
                                    ),
                                    SizedBox(height: 4.h),
                                    Row(
                                      children: [
                                        Text(
                                          'المتوفر: ${product.quantity}',
                                          style: TextStyle(
                                            fontSize: 12.sp,
                                            color: product.quantity == 0 ? AppColors.error : AppColors.textSecondary,
                                          ),
                                        ),
                                        SizedBox(width: 12.w),
                                        Text(
                                          CurrencyFormatter.format(product.sellingPrice),
                                          style: TextStyle(
                                            fontSize: 13.sp,
                                            fontWeight: FontWeight.bold,
                                            color: AppColors.primary,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove_circle_outline, color: AppColors.error),
                                    onPressed: cartItem.quantity > 0
                                        ? () => context.read<SalesCubit>().updateCartItemQuantity(product.id, cartItem.quantity - 1)
                                        : null,
                                  ),
                                  Text(
                                    '${cartItem.quantity}',
                                    style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle_outline, color: AppColors.primary),
                                    onPressed: product.quantity > cartItem.quantity
                                        ? () => context.read<SalesCubit>().addToCart(
                                      SaleItemEntity(
                                        productId: product.id,
                                        productName: product.name,
                                        quantity: 1,
                                        sellingPrice: product.sellingPrice,
                                        wholesalePrice: product.wholesalePrice,
                                      ),
                                    )
                                        : () {
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        const SnackBar(
                                          content: Text('الكمية المطلوبة تتجاوز الرصيد المتوفر في المخزون!'),
                                          backgroundColor: AppColors.warning,
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              Container(
                padding: EdgeInsets.all(16.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.08), blurRadius: 10, offset: const Offset(0, -4)),
                  ],
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('إجمالي العناصر: ${salesState.cartTotalItemsCount}', style: TextStyle(fontSize: 14.sp)),
                        Text('الربح المتوقع: ${CurrencyFormatter.format(salesState.cartTotalProfit)}',
                            style: TextStyle(fontSize: 14.sp, color: AppColors.success, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    SizedBox(height: 8.h),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('الإجمالي النهائي:', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                        Text(
                          CurrencyFormatter.format(salesState.cartTotalAmount),
                          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
                        ),
                      ],
                    ),
                    SizedBox(height: 14.h),
                    CustomButton(
                      text: 'إتمام البيع',
                      icon: Icons.check_circle,
                      onPressed: salesState.cart.isEmpty
                          ? () {}
                          : () async {
                        final success = await context.read<SalesCubit>().completeSale();
                        if (success && mounted) {
                          await context.read<InventoryCubit>().loadProducts();
                          await context.read<HomeCubit>().loadDashboardData();
                          Navigator.of(context).pop();
                        }
                      },
                      backgroundColor: salesState.cart.isEmpty ? AppColors.border : AppColors.primary,
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}