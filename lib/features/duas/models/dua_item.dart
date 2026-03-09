class DuaItem {
  final int? id;
  final String category;
  final String text;
  final String source;

  DuaItem({
    this.id,
    required this.category,
    required this.text,
    required this.source,
  });

  factory DuaItem.fromJson(Map<String, dynamic> json) {
    return DuaItem(
      id: json['id'] as int?,
      category: json['category'] as String? ?? '',
      text: json['text'] as String? ?? '',
      source: json['source'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {'id': id, 'category': category, 'text': text, 'source': source};
  }
}
