/// A user-presentable API failure.
///
/// The server returns a stable machine code; the UI maps it to a localized
/// message. We never surface raw server text to users.
class ApiError implements Exception {
  const ApiError({required this.statusCode, required this.code, this.message});

  final int statusCode;
  final String code;
  final String? message;

  @override
  String toString() => 'ApiError($statusCode $code)';
}
