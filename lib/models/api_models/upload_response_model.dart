class UploadResponse {
  final String sessionId;

  UploadResponse({required this.sessionId});

  factory UploadResponse.fromJson(Map<String, dynamic> json) {
    return UploadResponse(
      sessionId: json['session_id'],
    );
  }
}
