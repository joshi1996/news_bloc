import 'package:news_app/core/base/base_model.dart';

class BaseResponse<T extends BaseModel?> {
  List<T>? dataList;
  String? dataStr;
  String? message;
  String? statusCode;
  bool? isSuccess = false;

  dynamic actualData;
  T? get getData => dataList?.firstOrNull;
  bool get getIsSuccess => isSuccess ?? false;

  BaseResponse({this.message, this.statusCode, this.isSuccess});

  factory BaseResponse.fromJson(
    Map<String, dynamic> json,
    BaseModel? baseModel,
  ) {
    final baseResponse = BaseResponse<T>(
      isSuccess: (json['status']?.toLowerCase() == "ok") as bool? ?? false,
      message: json['message'] as String?,
      statusCode: json['status'] as String?,
    );
    final rawData = json['articles'];
    if (baseModel != null) {
      if (rawData is List) {
        baseResponse.dataList = List.from(
          rawData.map((x) => (baseModel.fromJson(x) as T?)),
        );
      } else if (rawData is Map<String, dynamic>) {
        baseResponse.dataList = [baseModel.fromJson(rawData) as T];
      }
    } else if (rawData is String) {
      baseResponse.dataStr = rawData;
    }
    baseResponse.actualData = rawData;
    return baseResponse;
  }
}
