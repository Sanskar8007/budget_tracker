class SearchResult {
  final String keyword;
  final String title;
  final String url;
  final String description;
  final DateTime timestamp;

  SearchResult({
    required this.keyword,
    required this.title,
    required this.url,
    required this.description,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() {
    return {
      'keyword': keyword,
      'title': title,
      'url': url,
      'description': description,
      'timestamp': timestamp.toIso8601String(),
    };
  }

  factory SearchResult.fromJson(Map<String, dynamic> json) {
    return SearchResult(
      keyword: json['keyword'] ?? '',
      title: json['title'] ?? '',
      url: json['url'] ?? '',
      description: json['description'] ?? '',
      timestamp: DateTime.parse(json['timestamp']),
    );
  }
}
