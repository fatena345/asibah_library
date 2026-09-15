import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/confirmation_dialog.dart';
import '../../../../core/widgets/custom_app_bar_curve.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/router/app_routes.dart';
import '../../domain/entities/product_entity.dart';
import '../cubit/inventory_cubit.dart';

class ProductDetailsScreen extends StatefulWidget {
  final ProductEntity product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  late ProductEntity currentProduct;

  @override
  void initState() {
    super.initState();
    currentProduct = widget.product;
  }

  void _onDelete() {
    ConfirmationDialog.show(
      context,
      title: AppStrings.deleteConfirmTitle,
      message: AppStrings.deleteConfirmMessage,
      onConfirm: () {
        context.read<InventoryCubit>().deleteProduct(currentProduct.id).then((_) {
          if (mounted) {
            Navigator.of(context).pop();
          }
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBarCurve(
        title: AppStrings.productDetails,
        leading: IconButton(
          icon: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(20.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.04),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                children: [
                  Center(
                    child: Container(
                      width: 64.w,
                      height: 64.w,
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight,
                        borderRadius: BorderRadius.circular(16.r),
                      ),
                      child: Icon(Icons.inventory_2, color: AppColors.primary, size: 32.sp),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    currentProduct.name,
                    style: TextStyle(
                      fontSize: 18.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary,
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    currentProduct.category,
                    style: TextStyle(
                      fontSize: 14.sp,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  if (currentProduct.isLowStock) ...[
                    SizedBox(height: 10.h),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                      decoration: BoxDecoration(
                        color: AppColors.warningLight,
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.warning_amber_rounded, color: AppColors.warning, size: 16.sp),
                          SizedBox(width: 6.w),
                          Text(
                            AppStrings.lowStockBadge,
                            style: TextStyle(
                              fontSize: 12.sp,
                              color: AppColors.warning,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                  SizedBox(height: 20.h),
                  const Divider(color: AppColors.divider),
                  SizedBox(height: 10.h),
                  _buildDetailRow(AppStrings.category, currentProduct.category),
                  _buildDetailRow(AppStrings.wholesalePrice, CurrencyFormatter.format(currentProduct.wholesalePrice)),
                  _buildDetailRow(AppStrings.sellingPrice, CurrencyFormatter.format(currentProduct.sellingPrice)),
                  _buildDetailRow(AppStrings.profit, CurrencyFormatter.format(currentProduct.profit), valueColor: AppColors.success),
                  _buildDetailRow(AppStrings.quantity, '${currentProduct.quantity}',
                      valueColor: currentProduct.isLowStock ? AppColors.error : null),
                  _buildDetailRow(AppStrings.alertQuantity, '${currentProduct.alertQuantity}'),
                  _buildDetailRow(AppStrings.createdAt, DateFormatter.format(currentProduct.createdAt)),
                ],
              ),
            ),
            SizedBox(height: 24.h),
            Row(
              children: [
                Expanded(
                  child: CustomButton(
                    text: AppStrings.editProduct,
                    icon: Icons.edit,
                    onPressed: () async {
                      final updated = await EditProductRoute($extra: currentProduct).push<ProductEntity>(context);
                      if (updated != null && mounted) {
                        setState(() {
                          currentProduct = updated;
                        });
                      }
                    },
                    backgroundColor: AppColors.primary,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: CustomButton(
                    text: AppStrings.delete,
                    icon: Icons.delete_outline,
                    onPressed: _onDelete,
                    backgroundColor: AppColors.error,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {Color? valueColor}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(fontSize: 14.sp, color: AppColors.textSecondary),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 14.sp,
              fontWeight: FontWeight.bold,
              color: valueColor ?? AppColors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}