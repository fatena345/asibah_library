import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/utils/date_formatter.dart';
import '../../../../core/widgets/custom_app_bar_curve.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/router/app_routes.dart';
import '../cubit/sales_cubit.dart';
import '../cubit/sales_state.dart';
import '../../../home/presentation/cubit/home_cubit.dart';

class SalesScreen extends StatefulWidget {
  const SalesScreen({super.key});

  @override
  State<SalesScreen> createState() => _SalesScreenState();
}

class _SalesScreenState extends State<SalesScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<SalesCubit>().loadSales();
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
        title: AppStrings.navSales,
        expandedHeight: 145,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
            onPressed: () {
              const NewSaleRoute().push(context).then((_) {
                context.read<SalesCubit>().loadSales();
                context.read<HomeCubit>().loadDashboardData();
              });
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
            onChanged: (val) => context.read<SalesCubit>().searchSales(val),
            decoration: InputDecoration(
              hintText: 'ابحث برقم الفاتورة أو اسم الصنف...',
              hintStyle: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
              prefixIcon: Icon(Icons.search, color: AppColors.primary, size: 20.sp),
              contentPadding: EdgeInsets.symmetric(vertical: 8.h),
              border: InputBorder.none,
            ),
          ),
        ),
      ),
      body: BlocBuilder<SalesCubit, SalesState>(
        builder: (context, state) {
          if (state.status == SalesStatus.loading && state.sales.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.sales.isEmpty) {
            return Center(
              child: Padding(
                padding: EdgeInsets.all(24.r),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: EdgeInsets.all(20.r),
                      decoration: const BoxDecoration(
                        color: AppColors.primaryLight,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.point_of_sale, size: 60.sp, color: AppColors.primary),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'لا توجد مبيعات حالياً',
                      style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'ابدأ بإجراء أول عملية بيع وسجل معاملاتك المالية بسهولة',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
                    ),
                    /*SizedBox(height: 20.h),
                    CustomButton(
                      text: 'عملية بيع جديدة',
                      icon: Icons.add,
                      width: 200.w,
                      onPressed: () {
                        const NewSaleRoute().push(context).then((_) {
                          context.read<SalesCubit>().loadSales();
                        });
                      },
                    ),*/
                  ],
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => context.read<SalesCubit>().loadSales(),
            child: ListView.separated(
              padding: EdgeInsets.all(16.r),
              itemCount: state.sales.length,
              separatorBuilder: (_, __) => SizedBox(height: 10.h),
              itemBuilder: (context, index) {
                final sale = state.sales[index];
                return InkWell(
                  onTap: () {
                    SaleDetailsRoute($extra: sale).push(context);
                  },
                  borderRadius: BorderRadius.circular(16.r),
                  child: Container(
                    padding: EdgeInsets.all(14.r),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16.r),
                      boxShadow: [
                        BoxShadow(color: Colors.black.withOpacity(0.04), blurRadius: 8, offset: const Offset(0, 2)),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(10.r),
                              decoration: BoxDecoration(
                                color: AppColors.primaryLight,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Icon(Icons.receipt_long, color: AppColors.primary, size: 24.sp),
                            ),
                            SizedBox(width: 12.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'فاتورة #${sale.id}',
                                  style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  DateFormatter.format(sale.date),
                                  style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              CurrencyFormatter.format(sale.totalAmount),
                              style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
                            ),
                            SizedBox(height: 4.h),
                            Text(
                              'ربح: ${CurrencyFormatter.format(sale.totalProfit)}',
                              style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.bold, color: AppColors.success),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        icon: const Icon(Icons.add_shopping_cart, color: Colors.white),
        label: const Text('عملية بيع جديدة', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        onPressed: () {
          const NewSaleRoute().push(context).then((_) {
            context.read<SalesCubit>().loadSales();
            context.read<HomeCubit>().loadDashboardData();
          });
        },
      ),
    );
  }
}