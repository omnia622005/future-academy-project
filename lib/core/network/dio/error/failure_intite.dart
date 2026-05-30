abstract class FailureEntity{}
class ServerFailure extends FailureEntity {}

class AuthorizationFailure extends FailureEntity {}

class ErrorResponse extends FailureEntity {
  String? message;

  ErrorResponse(this.message);
}

class NoConnectionException extends FailureEntity {}

class ExceptionCatcher extends FailureEntity {
  final String? message;

  ExceptionCatcher({this.message});
}
