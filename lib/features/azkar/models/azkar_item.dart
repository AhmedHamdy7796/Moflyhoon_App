class AzkarItem {
  final int id;
  final String text;
  final int count;
  final String? category;
  final String? source;
  final String? reward;

  AzkarItem({
    required this.id,
    required this.text,
    required this.count,
    this.category,
    this.source,
    this.reward,
  });

  factory AzkarItem.fromJson(Map<String, dynamic> json) {
    return AzkarItem(
      id: json['id'] as int,
      text: json['text'] as String,
      count: json['count'] as int,
      category: json['category'] as String?,
      source: json['source'] as String?,
      reward: json['reward'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'count': count,
      'category': category,
      'source': source,
      'reward': reward,
    };
  }
}
