import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'logging_service.g.dart';

@Riverpod(keepAlive: true)
LoggingService loggingService(LoggingServiceRef ref) {
  return LoggingService();
}

class LoggingService {
  void log(String message) {
    if (kDebugMode) {
      print('[IbadahQuest] $message');
    }
  }

  void error(String message, [dynamic error, StackTrace? stackTrace]) {
    if (kDebugMode) {
      print('[IbadahQuest Error] $message');
      if (error != null) print(error);
      if (stackTrace != null) print(stackTrace);
    }
  }
}
