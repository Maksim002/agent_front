class ApiResponse<T> {
  final String status;
  final T? data;
  final String? message;

  ApiResponse({required this.status, this.data, this.message});

  factory ApiResponse.fromJson(Map<String, dynamic> json, T Function(Object? json) fromJsonT) {
    return ApiResponse(
      status: json['status'] as String,
      data: json['data'] != null ? fromJsonT(json['data']) : null,
      message: json['message'] as String?,
    );
  }
}