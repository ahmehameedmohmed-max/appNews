import 'failure.dart';

Failure mapError(Exception e) {
  return Failure(e.toString());
}
