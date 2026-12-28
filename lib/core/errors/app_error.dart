/// Base class for all typed domain and infrastructure errors.
abstract class AppError implements Exception {
  const AppError(this.message, {this.details});

  final String message;
  final String? details;

  @override
  String toString() => details == null ? message : '$message ($details)';
}

final class ValidationError extends AppError {
  const ValidationError(super.message, {super.details, this.rowIndex});
  final int? rowIndex;
}

final class ImportError extends AppError {
  const ImportError(super.message, {super.details});
}

final class DatabaseError extends AppError {
  const DatabaseError(super.message, {super.details});
}

final class InsufficientDataError extends AppError {
  const InsufficientDataError(super.message, {super.details});
}

final class StaleDataError extends AppError {
  const StaleDataError(super.message, {super.details});
}

final class CalculationError extends AppError {
  const CalculationError(super.message, {super.details});
}
