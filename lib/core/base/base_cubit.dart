import 'dart:convert';
import 'package:news_app/core/base/base_state.dart';
import 'package:news_app/dependancy_inection.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BaseCubit<T extends BaseState> extends Cubit<T> {
  late Function(String errorRes) onApiError;
  bool isShowErrorMessage = true;

  BaseCubit() : super(Ideal() as T) {
    onApiError = (error) {
      var message = '';
      try {
        message = jsonDecode(jsonEncode(error))['meta']['message'];
      } catch (e) {
        message = error.toString();
      }
      if (isShowErrorMessage) showError(message);

      emit(ApiFailure(message) as T);
    };
  }

  void showError(String message) {
    appToastService.errorToast(message);
  }

  void showSuccess(String message) {
    appToastService.successToast(message);
  }
}
