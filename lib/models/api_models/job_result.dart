class JobResult {
  final String jobId;
  final String status;
  final String? resultUrl;
  final Map<String, dynamic>? metadata;

  JobResult({
    required this.jobId,
    required this.status,
    this.resultUrl,
    this.metadata,
  });

  factory JobResult.fromJson(Map<String, dynamic> json) {
    return JobResult(
      jobId: json['job_id'],
      status: json['status'],
      resultUrl: json['result_url'],
      metadata: json['metadata'],
    );
  }
}
