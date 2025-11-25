import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/core/theme/theme.dart';
import 'package:news_app/dependancy_inection.dart';
import 'package:news_app/features/dashboard/bloc/dashboard_bloc.dart';

class NewsApp extends StatelessWidget {
  const NewsApp({super.key});

  @override
  Widget build(BuildContext context) {
    ScreenUtil.init(
      context,
      designSize: const Size(360, 690),
      minTextAdapt: true,
    );
    return BlocProvider(
      create: (_) => DashboardBloc(),
      child: MaterialApp.router(
        routerDelegate: appRoute.routerDelegate,
        routeInformationParser: appRoute.routeInformationParser,
        routeInformationProvider: appRoute.routeInformationProvider,

        theme: appTheme,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
