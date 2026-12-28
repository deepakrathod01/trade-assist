import '../../core/errors/app_error.dart';

enum ProviderAuthState {
  unconfigured,
  configuredNeedsSession,
  authenticated,
  sessionExpired,
  rateLimited,
  error,
}

final class ProviderAuthException extends AppError {
  const ProviderAuthException(super.message, {super.details, this.isExpired = false});
  final bool isExpired;
}

final class ProviderRateLimitException extends AppError {
  const ProviderRateLimitException(super.message, {super.details, this.retryAfter});
  final Duration? retryAfter;
}

final class ProviderNetworkException extends AppError {
  const ProviderNetworkException(super.message, {super.details, this.statusCode});
  final int? statusCode;
}
