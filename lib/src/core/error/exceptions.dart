class ServerExceptions implements Exception {
  final int statusCode;

  ServerExceptions({required this.statusCode}); 
}

class NoInternetException implements Exception {}

class CacheException implements Exception {}

class InvalidInputException implements Exception {}
