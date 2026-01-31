import 'package:flutter/foundation.dart' show immutable;

@immutable
class CacheKeys {
  const CacheKeys._();

  static const String theme = "theme";
  static const String locale = "locale";
  static const String userId = "userId";
  static const String cartCount = "cartCount";
}
