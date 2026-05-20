abstract class Failure {
  const Failure(this.message);

  final String message;
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message);
}

class ParseFailure extends Failure {
  const ParseFailure(super.message);
}

class AIFailure extends Failure {
  const AIFailure(super.message);
}

class UnknownFailure extends Failure {
  const UnknownFailure(super.message);
}
