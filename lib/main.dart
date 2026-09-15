import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/constants/app_strings.dart';
import 'core/router/app_router.dart';
import 'core/services/isar_service.dart';
import 'core/services/service_locator.dart';
import 'core/theme/app_theme.dart';
import 'features/home/presentation/cubit/home_cubit.dart';
import 'features/inventory/presentation/cubit/inventory_cubit.dart';
import 'features/purchases/presentation/cubit/purchases_cubit.dart';
import 'features/reports/presentation/cubit/reports_cubit.dart';
import 'features/sales/presentation/cubit/sales_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // ضبط اتجاه شريط الحالة وألوانه
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    ),
  );

  // تهيئة Isar DB ومحدد التبعيات (DI)
  await IsarService.init();
  setupServiceLocator();

  runApp(const AlOsaybaApp());
}

class AlOsaybaApp extends StatelessWidget {
  const AlOsaybaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<InventoryCubit>(
          create: (_) => sl<InventoryCubit>(),
        ),
        BlocProvider<HomeCubit>(
          create: (_) => sl<HomeCubit>(),
        ),
        // أضف إلى MultiBlocProvider في lib/main.dart:
        BlocProvider<SalesCubit>(create: (_) => sl<SalesCubit>()),
        BlocProvider<PurchasesCubit>(create: (_) => sl<PurchasesCubit>()),
        BlocProvider<ReportsCubit>(create: (_) => sl<ReportsCubit>()),
      ],
      child: ScreenUtilInit(
        designSize: const Size(375, 812),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp.router(
            title: AppStrings.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.lightTheme,
            routerConfig: AppRouter.router,
            locale: const Locale('ar'),
            supportedLocales: const [
              Locale('ar'),
            ],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
          );
        },
      ),
    );
  }
}