class GenerateResponse {
  final String jobId;

  GenerateResponse({required this.jobId});

  factory GenerateResponse.fromJson(dynamic json) {
    return GenerateResponse(jobId: json as String);
  }
}
