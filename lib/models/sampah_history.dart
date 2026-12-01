import 'dart:convert';

class SampahHistory {
  final String id;
  final String query;
  final String response;
  final String category; // 'pilah' atau 'diy'
  final DateTime createdAt;

  SampahHistory({
    required this.id,
    required this.query,
    required this.response,
    required this.category,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'query': query,
      'response': response,
      'category': category,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory SampahHistory.fromMap(Map<String, dynamic> map) {
    return SampahHistory(
      id: map['id'] ?? '',
      query: map['query'] ?? '',
      response: map['response'] ?? '',
      category: map['category'] ?? 'pilah',
      createdAt: DateTime.tryParse(map['createdAt'] ?? '') ?? DateTime.now(),
    );
  }

  String toJson() => json.encode(toMap());

  factory SampahHistory.fromJson(String source) =>
      SampahHistory.fromMap(json.decode(source));
}
