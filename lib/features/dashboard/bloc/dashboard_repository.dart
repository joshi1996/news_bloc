import 'package:news_app/core/base/base_response.dart';
import 'package:news_app/core/network/api_caller.dart';
import 'package:news_app/core/network/api_constants.dart';
import 'package:news_app/features/dashboard/model/new_model.dart';

class DashboardRepository extends ApiCaller {
  Future<BaseResponse<NewsModel?>> getTodaysNews({
    Function(String)? onApiError,
  }) async {
    var data = await executeApiCall<NewsModel>(
      endPoint: ApiConstants.baseUrl,
      onApiError: onApiError,
      method: MethodEnum.get,
      baseModel: NewsModel(),
    );
    return data;
  }
}
