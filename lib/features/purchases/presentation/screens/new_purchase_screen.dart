import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/custom_app_bar_curve.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../../inventory/domain/entities/product_entity.dart';
import '../../../inventory/presentation/cubit/inventory_cubit.dart';
import '../../../inventory/presentation/cubit/inventory_state.dart';
import '../../../home/presentation/cubit/home_cubit.dart';
import '../../domain/entities/purchase_item_entity.dart';
import '../cubit/purchases_cubit.dart';
import '../cubit/purchases_state.dart';

class NewPurchaseScreen extends StatefulWidget {
  const NewPurchaseScreen({super.key});

  @override
  State<NewPurchaseScreen> createState() => _NewPurchaseScreenState();
}

class _NewPurchaseScreenState extends State<NewPurchaseScreen> {
  ProductEntity? _selectedProduct;
  final _quantityController = TextEditingController();
  final _wholesalePriceController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<InventoryCubit>().loadProducts();
    context.read<PurchasesCubit>().clearItems();
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _wholesalePriceController.dispose();
    super.dispose();
  }

  void _onAddItem() {
    if (_selectedProduct == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('يرجى اختيار الصنف أولاً')));
      return;
    }
    final quantity = int.tryParse(_quantityController.text.trim()) ?? 0;
    final price = double.tryParse(_wholesalePriceController.text.trim()) ?? 0.0;

    if (quantity <= 0 || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('يرجى إدخال كمية وسعر صحيحين')));
      return;
    }

    context.read<PurchasesCubit>().addItem(
      PurchaseItemEntity(
        productId: _selectedProduct!.id,
        productName: _selectedProduct!.name,
        quantity: quantity,
        wholesalePrice: price,
      ),
    );

    setState(() {
      _selectedProduct = null;
      _quantityController.clear();
      _wholesalePriceController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBarCurve(
        title: 'عملية شراء وتوريد',
        leading: IconButton(
          icon: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: BlocBuilder<PurchasesCubit, PurchasesState>(
        builder: (context, state) {
          return Column(
            children: [
              Container(
                margin: EdgeInsets.all(12.r),
                padding: EdgeInsets.all(14.r),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16.r),
                ),
                child: Column(
                  children: [
                    BlocBuilder<InventoryCubit, InventoryState>(
                      builder: (context, invState) {
                        return DropdownButtonFormField<ProductEntity>(
                          value: _selectedProduct,
                          hint: const Text('اختر الصنف المراد شراؤه'),
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 10.h),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10.r)),
                          ),
                          items: invState.products.map((prod) {
                            return DropdownMenuItem(
                              value: prod,
                              child: Text(prod.name),
                            );
                          }).toList(),
                          onChanged: (val) {
                            setState(() {
                              _selectedProduct = val;
                              if (val != null) {
                                _wholesalePriceController.text = val.wholesalePrice.toString();
                              }
                            });
                          },
                        );
                      },
                    ),
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        Expanded(
                          child: CustomTextField(
                            controller: _quantityController,
                            label: 'الكمية المشتراة',
                            hint: '0',
                            keyboardType: TextInputType.number,
                          ),
                        ),
                        SizedBox(width: 10.w),
                        Expanded(
                          child: CustomTextField(
                            controller: _wholesalePriceController,
                            label: 'سعر الجملة للقطعة',
                            hint: '0.00',
                            keyboardType: const TextInputType.numberWithOptions(decimal: true),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    CustomButton(
                      text: 'إضافة إلى القائمة',
                      icon: Icons.add,
                      backgroundColor: AppColors.primaryLight,
                      textColor: AppColors.primary,
                      onPressed: _onAddItem,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: state.currentItems.isEmpty
                    ? const Center(child: Text('لم يتم إضافة أي بضائع للقائمة بعد'))
                    : ListView.separated(
                  padding: EdgeInsets.symmetric(horizontal: 12.w),
                  itemCount: state.currentItems.length,
                  separatorBuilder: (_, __) => SizedBox(height: 8.h),
                  itemBuilder: (context, index) {
                    final item = state.currentItems[index];
                    return Container(
                      padding: EdgeInsets.all(12.r),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12.r),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.productName, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                                Text(
                                  '${item.quantity} × ${CurrencyFormatter.format(item.wholesalePrice)}',
                                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12.sp),
                                ),
                              ],
                            ),
                          ),
                          Text(
                            CurrencyFormatter.format(item.subtotal),
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp, color: AppColors.primary),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, color: AppColors.error),
                            onPressed: () => context.read<PurchasesCubit>().removeItem(item.productId),
                          ),
                        ],
                      ),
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
                        Text('إجمالي تكلفة الشراء:', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                        Text(
                          CurrencyFormatter.format(state.totalAmount),
                          style: TextStyle(fontSize: 20.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
                        ),
                      ],
                    ),
                    SizedBox(height: 12.h),
                    CustomButton(
                      text: 'حفظ وتحديث المخزون',
                      icon: Icons.check,
                      onPressed: state.currentItems.isEmpty
                          ? () {}
                          : () async {
                        final success = await context.read<PurchasesCubit>().completePurchase();
                        if (success && mounted) {
                          await context.read<InventoryCubit>().loadProducts();
                          await context.read<HomeCubit>().loadDashboardData();
                          Navigator.of(context).pop();
                        }
                      },
                      backgroundColor: state.currentItems.isEmpty ? AppColors.border : AppColors.primary,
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