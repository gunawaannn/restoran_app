sealed class ApiState<T> {
  const ApiState();
}

class Idle<T> extends ApiState<T> {
  const Idle();
}

class Loading<T> extends ApiState<T> {
  const Loading();
}

class Success<T> extends ApiState<T> {
  final T data;
  const Success(this.data);
}

class Failure<T> extends ApiState<T> {
  final String message;
  const Failure(this.message);
}
