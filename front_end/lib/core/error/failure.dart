import '../../data/models/error_model.dart';

abstract class Failure {
  final String message;
  Failure(this.message);
}

class ServerFailure extends Failure {
  final ErrorModel errorModel;
  ServerFailure({required this.errorModel}) : super(errorModel.message);
}

class OfflineFailure extends Failure {
  final ErrorModel errorModel;
  OfflineFailure({required this.errorModel}) : super(errorModel.message);
}

class ConnectionFailure extends Failure {
  ConnectionFailure(super.message);
}
