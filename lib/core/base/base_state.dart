abstract class BaseState {}

class Ideal extends BaseState {}

class Loading extends BaseState {}

class ApiSuccess<T> extends BaseState {
  T data;

  ApiSuccess(this.data);
}

class ApiFailure<T> extends BaseState {
  T data;

  ApiFailure(this.data);
}
