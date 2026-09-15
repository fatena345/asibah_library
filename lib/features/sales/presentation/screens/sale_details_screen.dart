import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/custom_app_bar_curve.dart';
import '../../domain/entities/sale_entity.dart';

class SaleDetailsScreen extends StatelessWidget {
  final SaleEntity sale;

  const SaleDetailsScreen({super.key, required this.sale});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: CustomAppBarCurve(
        title: 'تفاصيل فاتورة البيع #${sale.id}',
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
                      Text('#${sale.id}', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                    ],
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('تاريخ العملية:', style: TextStyle(color: AppColors.textSecondary, fontSize: 13.sp)),
                      Text(DateFormatter.format(sale.date), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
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
                  Text('الأصناف المباعة', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                  const Divider(color: AppColors.divider),
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: sale.items.length,
                    separatorBuilder: (_, __) => const Divider(color: AppColors.divider),
                    itemBuilder: (context, index) {
                      final item = sale.items[index];
                      return Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(item.productName, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                                SizedBox(height: 2.h),
                                Text(
                                  '${item.quantity} × ${CurrencyFormatter.format(item.sellingPrice)}',
                                  style: TextStyle(color: AppColors.textSecondary, fontSize: 12.sp),
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(CurrencyFormatter.format(item.subtotal), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                              Text('ربح: ${CurrencyFormatter.format(item.profit)}', style: TextStyle(color: AppColors.success, fontSize: 11.sp)),
                            ],
                          )
                        ],
                      );
                    },
                  ),
                  const Divider(color: AppColors.divider),
                  SizedBox(height: 8.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('إجمالي الربح:', style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: AppColors.success)),
                      Text(CurrencyFormatter.format(sale.totalProfit), style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: AppColors.success)),
                    ],
                  ),
                  SizedBox(height: 6.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('الإجمالي الكلي:', style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.bold)),
                      Text(CurrencyFormatter.format(sale.totalAmount), style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.primary)),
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