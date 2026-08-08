class AiResult {
  final bool success;
  final String content;
  final String? error;

  const AiResult({required this.success, required this.content, this.error});

  factory AiResult.fromJson(Map<String, dynamic> json) {
    return AiResult(
      success: json['success'] == true,
      content: (json['content'] ?? '').toString(),
      error: json['error']?.toString(),
    );
  }
}
