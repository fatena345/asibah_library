import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/custom_app_bar_curve.dart';
import '../../domain/entities/purchase_entity.dart';

class PurchaseDetailsScreen extends StatelessWidget {
  final PurchaseEntity purchase;

  const PurchaseDetailsScreen({super.key, required this.purchase});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBarCurve(
        title: 'تفاصيل فاتورة الشراء #${purchase.id}',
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
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('رقم الفاتورة:', style: TextStyle(color: AppColors.textSecondary, fontSize: 13.sp)),
                      Text('#${purchase.id}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('تاريخ الشراء:', style: TextStyle(color: AppColors.textSecondary, fontSize: 13.sp)),
                      Text(DateFormatter.format(purchase.date), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Container(
              padding: EdgeInsets.all(16.r),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('البضائع المستلمة', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                  const Divider(color: AppColors.divider),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: purchase.items.length,
                    separatorBuilder: (_, __) => const Divider(color: AppColors.divider),
                    itemBuilder: (context, index) {
                      final item = purchase.items[index];
                      return Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.productName, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                                SizedBox(height: 2.h),
                                Text(
                                  '${item.quantity} قطعة × ${CurrencyFormatter.format(item.wholesalePrice)}',
                                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12.sp),
                                ),
                              ],
                            ),
                          ),
                          Text(CurrencyFormatter.format(item.subtotal), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                        ],
                      );
                    },
                  ),
                  const Divider(color: AppColors.divider),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('إجمالي الشراء:', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                      Text(CurrencyFormatter.format(purchase.totalAmount), style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.primary)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}