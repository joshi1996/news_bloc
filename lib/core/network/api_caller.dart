import 'dart:io';
import 'package:news_app/core/base/base_model.dart';
import 'package:news_app/core/base/base_response.dart';
import 'package:news_app/dependancy_inection.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

mixin class ApiCaller {
  int apiRetryCount = 0;

  Future<BaseResponse<T?>> executeApiCall<T extends BaseModel>({
    String? endPoint,
    Map<String, dynamic>? queryParam,
    Map<String, dynamic>? reqData,
    Function(String)? onApiError,
    BaseModel? baseModel,
    MethodEnum method = MethodEnum.post,
  }) async {
    try {
      apiRetryCount++;
      var data =
          ((method == MethodEnum.post)
                  ? (await apiService.post(
                      endPoint: endPoint ?? '',
                      data: reqData ?? {},
                      queryParams: queryParam ?? {},
                    ))
                  : (await apiService.get(endPoint: endPoint ?? '')))
              .data;
      final baseResponse = BaseResponse<T>.fromJson(data, baseModel);

      if (baseResponse.isSuccess ?? false) {
        return baseResponse;
      } else if (baseResponse.statusCode == '406' ||
          baseResponse.statusCode == '403' && apiRetryCount < 3) {
        return baseResponse;
      } else if (baseResponse.statusCode == '404') {
        return baseResponse;
      } else {
        if (onApiError != null) onApiError(baseResponse.message ?? '');
        apiRetryCount = 0;
      }
    } catch (e, stack) {
      debugPrintStack(stackTrace: stack);
      _handleApiError(e, onApiError);
    }
    return BaseResponse<T?>(
      isSuccess: false,
      statusCode: '500',
      message: "Something went wrong",
    );
  }

  void _handleApiError(e, Function(String)? onApiError) {
    var message = "Something went wrong";
    if (e is DioException) {
      if (e.error != null) {
        message = (e.error).toString();
      } else {
        message = 'Something went wrong'; //e.response?.data['error'];
      }
    } else if (e is HttpException) {
      message = e.message;
    }
    debugPrint(e.toString());
    if (onApiError != null) onApiError(message);
  }
}

enum MethodEnum { get, post }
