import 'package:dio/dio.dart';

extension ApiResponseUtils on Response {
  String toErrorMessage() {
    final data = this.data;
    final StringBuffer errorMsg = StringBuffer();
    if (data["data"] != null) {
      final errors = data["data"]["errors"] as Map<String, dynamic>?;
      if (errors != null) {
        errors.forEach((key, value) {
          errorMsg.write("$key: ");
          if (value is List) {
            errorMsg.write(value.join(", "));
          }
        });
      }
    }
    return errorMsg.isNotEmpty ? errorMsg.toString() : data["message"] ?? "";
  }
}
