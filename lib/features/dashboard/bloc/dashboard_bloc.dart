import 'package:news_app/core/base/base_cubit.dart';
import 'package:news_app/core/base/base_state.dart';
import 'package:news_app/features/dashboard/bloc/dashboard_repository.dart';
import 'package:news_app/features/dashboard/model/new_model.dart';

class DashboardBloc extends BaseCubit {
  final _dashboardRepo = DashboardRepository();
  List<NewsModel?> newsModel = [];

  DashboardBloc() : super();

  Future<void> getTodaysNews() async {
    emit(Loading());

    final response = await _dashboardRepo.getTodaysNews(onApiError: onApiError);

    if (response.isSuccess ?? false) {
      if (response.dataList?.isNotEmpty ?? false) {
        newsModel = response.dataList ?? [];
      }
      emit(ApiSuccess(newsModel));
    } else {
      emit(ApiFailure(response.statusCode ?? ''));
    }
  }
}
