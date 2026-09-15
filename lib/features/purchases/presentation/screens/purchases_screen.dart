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
import '../cubit/purchases_cubit.dart';
import '../cubit/purchases_state.dart';
import '../../../home/presentation/cubit/home_cubit.dart';

class PurchasesScreen extends StatefulWidget {
  const PurchasesScreen({super.key});

  @override
  State<PurchasesScreen> createState() => _PurchasesScreenState();
}

class _PurchasesScreenState extends State<PurchasesScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<PurchasesCubit>().loadPurchases();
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
        title: AppStrings.navPurchases,
        expandedHeight: 145,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_box_outlined, color: Colors.white),
            onPressed: () {
              const NewPurchaseRoute().push(context).then((_) {
                context.read<PurchasesCubit>().loadPurchases();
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
            onChanged: (val) => context.read<PurchasesCubit>().searchPurchases(val),
            decoration: InputDecoration(
              hintText: 'ابحث برقم الإذن أو اسم الصنف...',
              hintStyle: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
              prefixIcon: Icon(Icons.search, color: AppColors.primary, size: 20.sp),
              contentPadding: EdgeInsets.symmetric(vertical: 8.h),
              border: InputBorder.none,
            ),
          ),
        ),
      ),
      body: BlocBuilder<PurchasesCubit, PurchasesState>(
        builder: (context, state) {
          if (state.status == PurchasesStatus.loading && state.purchases.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.purchases.isEmpty) {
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
                      child: Icon(Icons.shopping_bag_outlined, size: 60.sp, color: AppColors.primary),
                    ),
                    SizedBox(height: 16.h),
                    Text(
                      'لا توجد عمليات توريد حالياً',
                      style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                    ),
                    SizedBox(height: 8.h),
                    Text(
                      'سجل بضائعك الموردة وأضفها إلى المخزون بسهولة',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
                    ),
                    /*SizedBox(height: 20.h),
                    CustomButton(
                      text: 'عملية شراء جديدة',
                      icon: Icons.add,
                      width: 200.w,
                      onPressed: () {
                        const NewPurchaseRoute().push(context).then((_) {
                          context.read<PurchasesCubit>().loadPurchases();
                        });
                      },
                    ),*/
                  ],
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () => context.read<PurchasesCubit>().loadPurchases(),
            child: ListView.separated(
              padding: EdgeInsets.all(16.r),
              itemCount: state.purchases.length,
              separatorBuilder: (_, __) => SizedBox(height: 10.h),
              itemBuilder: (context, index) {
                final purchase = state.purchases[index];
                return InkWell(
                  onTap: () {
                    PurchaseDetailsRoute($extra: purchase).push(context);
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
                                color: AppColors.warningLight,
                                borderRadius: BorderRadius.circular(12.r),
                              ),
                              child: Icon(Icons.local_shipping_outlined, color: AppColors.warning, size: 24.sp),
                            ),
                            SizedBox(width: 12.w),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'فاتورة شراء #${purchase.id}',
                                  style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
                                ),
                                SizedBox(height: 4.h),
                                Text(
                                  '${DateFormatter.format(purchase.date)} • ${purchase.totalItemsCount} قطعة',
                                  style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary),
                                ),
                              ],
                            ),
                          ],
                        ),
                        Text(
                          CurrencyFormatter.format(purchase.totalAmount),
                          style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary),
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
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text('عملية شراء جديدة', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        onPressed: () {
          const NewPurchaseRoute().push(context).then((_) {
            context.read<PurchasesCubit>().loadPurchases();
            context.read<HomeCubit>().loadDashboardData();
          });
        },
      ),
    );
  }
}