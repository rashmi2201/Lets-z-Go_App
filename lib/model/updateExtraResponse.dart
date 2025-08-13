class UpdateExtraResponse {
  final bool success;
  final String message;

  UpdateExtraResponse({required this.success, required this.message});

  factory UpdateExtraResponse.fromJson(Map<String, dynamic> json) {
    return UpdateExtraResponse(
      success: json['success'] ?? false,
      message: json['message'] ?? '',
    );
  }
}
