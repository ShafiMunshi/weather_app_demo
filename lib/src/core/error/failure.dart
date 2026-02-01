import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  @override
  List<Object?> get props => [];
}

class ServerFailure extends Failure {}

class NetworkFailure extends Failure {}

class CacheFailure extends Failure {
  final String message;

  CacheFailure(this.message);

  @override
  List<Object?> get props => [message];
}

class PlatformFailure extends Failure {
  final String message;

  PlatformFailure([this.message = "Platform Error"]);

  @override
  List<Object?> get props => [message];
}
