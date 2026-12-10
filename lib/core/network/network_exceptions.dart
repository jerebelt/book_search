class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  const NetworkException({required this.message, this.statusCode});

  @override
  String toString() => 'NetworkExceptions($statusCode): $message';
}

class NoInternetException extends NetworkException {
  const NoInternetException() : super(message: 'Sin conexión a internet');
}

class ServerException extends NetworkException {
  ServerException({super.message = 'Error en el servidor', int? statusCode})
    : super(statusCode: statusCode);
}

class UnauthorizedException extends NetworkException {
  const UnauthorizedException()
    : super(message: 'API Key inválida o cuota excedida', statusCode: 403);
}
