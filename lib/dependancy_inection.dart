import 'package:news_app/app/routes/app_route_helper.dart';
import 'package:news_app/core/network/api_service.dart';
import 'package:news_app/shared/toast_service.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';

abstract class DiLocator {
  static void registorDi() {
    final getIt = GetIt.instance;
    getIt.registerLazySingleton<ApiService>(() => ApiService());
    getIt.registerLazySingleton<GoRouter>(() => AppRouteHelper().router);
    getIt.registerLazySingleton<ToastService>(() => ToastService());
  }
}

final apiService = GetIt.I<ApiService>();
final appRoute = GetIt.I<GoRouter>();
final appContext = rootNavigatorKey.currentContext!;
final appToastService = GetIt.I<ToastService>();
