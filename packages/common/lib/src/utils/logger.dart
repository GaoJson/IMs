import 'dart:developer';

/// print full log
class Logger {
  static void Function(String msg, {String name}) logFn = log;
  // Sample of abstract logging function
  static void print(dynamic text, {bool isError = false}) {
    logFn('** $text, isError [$isError]', name: 'OpenIM-App');
  }
}
