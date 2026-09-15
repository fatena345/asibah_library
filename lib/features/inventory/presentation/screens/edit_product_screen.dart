import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/widgets/custom_app_bar_curve.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/custom_text_field.dart';
import '../../domain/entities/product_entity.dart';
import '../cubit/inventory_cubit.dart';

class EditProductScreen extends StatefulWidget {
  final ProductEntity product;

  const EditProductScreen({super.key, required this.product});

  @override
  State<EditProductScreen> createState() => _EditProductScreenState();
}

class _EditProductScreenState extends State<EditProductScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _categoryController;
  late TextEditingController _wholesalePriceController;
  late TextEditingController _sellingPriceController;
  late TextEditingController _quantityController;
  late TextEditingController _alertQuantityController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.product.name);
    _categoryController = TextEditingController(text: widget.product.category);
    _wholesalePriceController = TextEditingController(text: widget.product.wholesalePrice.toString());
    _sellingPriceController = TextEditingController(text: widget.product.sellingPrice.toString());
    _quantityController = TextEditingController(text: widget.product.quantity.toString());
    _alertQuantityController = TextEditingController(text: widget.product.alertQuantity.toString());
  }

  @override
  void dispose() {
    _nameController.dispose();
    _categoryController.dispose();
    _wholesalePriceController.dispose();
    _sellingPriceController.dispose();
    _quantityController.dispose();
    _alertQuantityController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      final updatedProduct = ProductEntity(
        id: widget.product.id,
        name: _nameController.text.trim(),
        category: _categoryController.text.trim(),
        wholesalePrice: double.parse(_wholesalePriceController.text.trim()),
        sellingPrice: double.parse(_sellingPriceController.text.trim()),
        quantity: int.parse(_quantityController.text.trim()),
        alertQuantity: int.parse(_alertQuantityController.text.trim()),
        createdAt: widget.product.createdAt,
      );

      context.read<InventoryCubit>().updateProduct(updatedProduct).then((_) {
        if (mounted) {
          Navigator.of(context).pop(updatedProduct);
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBarCurve(
        title: AppStrings.editProduct,
        leading: IconButton(
          icon: const Icon(Icons.arrow_forward_ios_rounded, color: Colors.white),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16.r),
        child: Form(
          key: _formKey,
          child: Container(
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
                CustomTextField(
                  controller: _nameController,
                  label: AppStrings.productName,
                  hint: 'أدخل اسم الصنف',
                  prefixIcon: Icons.edit_note,
                  validator: (value) =>
                      (value == null || value.trim().isEmpty) ? 'يرجى إدخال اسم الصنف' : null,
                ),
                SizedBox(height: 16.h),
                CustomTextField(
                  controller: _categoryController,
                  label: AppStrings.category,
                  hint: 'التصنيف',
                  prefixIcon: Icons.category_outlined,
                  validator: (value) =>
                      (value == null || value.trim().isEmpty) ? 'يرجى إدخال التصنيف' : null,
                ),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _wholesalePriceController,
                        label: AppStrings.wholesalePrice,
                        hint: '0.00',
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        prefixIcon: Icons.price_change_outlined,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) return 'مطلوب';
                          if (double.tryParse(value) == null) return 'غير صالح';
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: CustomTextField(
                        controller: _sellingPriceController,
                        label: AppStrings.sellingPrice,
                        hint: '0.00',
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        prefixIcon: Icons.sell_outlined,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) return 'مطلوب';
                          if (double.tryParse(value) == null) return 'غير صالح';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 16.h),
                Row(
                  children: [
                    Expanded(
                      child: CustomTextField(
                        controller: _quantityController,
                        label: AppStrings.quantity,
                        hint: '0',
                        keyboardType: TextInputType.number,
                        prefixIcon: Icons.format_list_numbered,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) return 'مطلوب';
                          if (int.tryParse(value) == null) return 'غير صالح';
                          return null;
                        },
                      ),
                    ),
                    SizedBox(width: 12.w),
                    Expanded(
                      child: CustomTextField(
                        controller: _alertQuantityController,
                        label: AppStrings.alertQuantity,
                        hint: '0',
                        keyboardType: TextInputType.number,
                        prefixIcon: Icons.notification_important_outlined,
                        validator: (value) {
                          if (value == null || value.trim().isEmpty) return 'مطلوب';
                          if (int.tryParse(value) == null) return 'غير صالح';
                          return null;
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 28.h),
                CustomButton(
                  text: AppStrings.saveChanges,
                  icon: Icons.check_circle_outline,
                  onPressed: _submit,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}