import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../../core/widgets/custom_app_bar_curve.dart';
import '../cubit/reports_cubit.dart';
import '../cubit/reports_state.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    context.read<ReportsCubit>().loadReportsData();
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
        title: AppStrings.navReports,
        expandedHeight: 145,
        bottomContent: Container(
          height: 44.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
          child: TextField(
            controller: _searchController,
            onChanged: (val) => context.read<ReportsCubit>().search(val),
            decoration: InputDecoration(
              hintText: 'ابحث في التقارير والأصناف الأكثر مبيعاً...',
              hintStyle: TextStyle(fontSize: 13.sp, color: AppColors.textSecondary),
              prefixIcon: Icon(Icons.search, color: AppColors.primary, size: 20.sp),
              contentPadding: EdgeInsets.symmetric(vertical: 8.h),
              border: InputBorder.none,
            ),
          ),
        ),
      ),
      body: BlocBuilder<ReportsCubit, ReportsState>(
        builder: (context, state) {
          if (state.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          final filteredTopSelling = state.topSellingProducts.where((p) =>
              p.productName.toLowerCase().contains(state.searchQuery.toLowerCase())
          ).toList();

          return RefreshIndicator(
            onRefresh: () => context.read<ReportsCubit>().loadReportsData(),
            child: SingleChildScrollView(
              padding: EdgeInsets.all(16.r),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildPeriodFilter(context, state.period),
                  SizedBox(height: 16.h),
                  _buildSummaryGrid(state),
                  SizedBox(height: 20.h),
                  _buildSectionTitle('الأصناف الأكثر مبيعاً'),
                  SizedBox(height: 8.h),
                  if (filteredTopSelling.isEmpty)
                    _buildEmptyCard('لا توجد مبيعات مسجلة في هذه الفترة')
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: filteredTopSelling.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (context, index) {
                        final item = filteredTopSelling[index];
                        return Container(
                          padding: EdgeInsets.all(12.r),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                children: [
                                  CircleAvatar(
                                    radius: 14.r,
                                    backgroundColor: AppColors.primaryLight,
                                    child: Text(
                                      '${index + 1}',
                                      style: TextStyle(fontSize: 12.sp, fontWeight: FontWeight.bold, color: AppColors.primary),
                                    ),
                                  ),
                                  SizedBox(width: 10.w),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(item.productName, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                                      Text('الكمية المباعة: ${item.totalSold}', style: TextStyle(fontSize: 12.sp, color: AppColors.textSecondary)),
                                    ],
                                  ),
                                ],
                              ),
                              Text(CurrencyFormatter.format(item.totalRevenue),
                                  style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.primary, fontSize: 14.sp)),
                            ],
                          ),
                        );
                      },
                    ),
                  SizedBox(height: 20.h),
                  _buildSectionTitle('الأصناف المنخفضة في المخزون (تحت حد الأمان)'),
                  SizedBox(height: 8.h),
                  if (state.lowStockProducts.isEmpty)
                    _buildEmptyCard('المخزون ممتاز، لا توجد أصناف منخفضة')
                  else
                    ListView.separated(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: state.lowStockProducts.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (context, index) {
                        final item = state.lowStockProducts[index];
                        return Container(
                          padding: EdgeInsets.all(12.r),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12.r),
                            border: Border.all(color: AppColors.error.withOpacity(0.3)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.warning_amber_rounded, color: AppColors.error),
                              SizedBox(width: 10.w),
                              Expanded(
                                child: Text(item.name, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14.sp)),
                              ),
                              Text('المتبقي: ${item.quantity} / الحد: ${item.alertQuantity}',
                                  style: TextStyle(fontSize: 12.sp, color: AppColors.error, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        );
                      },
                    ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildPeriodFilter(BuildContext context, ReportPeriod current) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _filterChip(context, 'اليوم', ReportPeriod.today, current),
          SizedBox(width: 8.w),
          _filterChip(context, 'هذا الأسبوع', ReportPeriod.thisWeek, current),
          SizedBox(width: 8.w),
          _filterChip(context, 'هذا الشهر', ReportPeriod.thisMonth, current),
          SizedBox(width: 8.w),
          _filterChip(context, 'كل الفترات', ReportPeriod.allTime, current),
        ],
      ),
    );
  }

  Widget _filterChip(BuildContext context, String label, ReportPeriod period, ReportPeriod current) {
    final isSelected = period == current;
    return ChoiceChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (_) => context.read<ReportsCubit>().changePeriod(period),
      selectedColor: AppColors.primary,
      backgroundColor: Colors.white,
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : AppColors.textPrimary,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  Widget _buildSummaryGrid(ReportsState state) {
    return GridView.count(
      crossAxisCount: 2,
      crossAxisSpacing: 10.w,
      mainAxisSpacing: 10.h,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      childAspectRatio: 1.45,
      children: [
        _buildStatCard('إجمالي المبيعات', CurrencyFormatter.format(state.totalSales), Icons.trending_up, AppColors.primary),
        _buildStatCard('إجمالي الأرباح', CurrencyFormatter.format(state.totalProfit), Icons.monetization_on_outlined, AppColors.success),
        _buildStatCard('إجمالي المشتريات', CurrencyFormatter.format(state.totalPurchases), Icons.shopping_cart_outlined, AppColors.warning),
        _buildStatCard('قيمة المخزون الإجمالية', CurrencyFormatter.format(state.totalStockValue), Icons.account_balance, AppColors.primaryDark),
        _buildStatCard('عدد الأصناف', '${state.totalProducts} صنف', Icons.category_outlined, Colors.indigo),
        _buildStatCard('إجمالي قطع المخزون', '${state.totalStockQuantity} قطعة', Icons.inventory, Colors.teal),
      ],
    );
  }

  Widget _buildStatCard(String title, String value, IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14.r),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 6, offset: const Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 22.sp),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: TextStyle(fontSize: 11.sp, color: AppColors.textSecondary)),
              Text(value, style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(title, style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: AppColors.textPrimary));
  }

  Widget _buildEmptyCard(String msg) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(16.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Center(child: Text(msg, style: TextStyle(color: AppColors.textSecondary, fontSize: 13.sp))),
    );
  }
}