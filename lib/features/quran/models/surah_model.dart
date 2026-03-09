class SurahModel {
  final int id;
  final int number;
  final String nameAr;
  final String nameEn;
  final String type;
  final int ayatCount;

  SurahModel({
    required this.id,
    required this.number,
    required this.nameAr,
    required this.nameEn,
    required this.type,
    required this.ayatCount,
  });

  factory SurahModel.fromJson(Map<String, dynamic> json) {
    return SurahModel(
      id: int.parse(json['id'].toString()),
      number: int.parse(json['number'].toString()),
      nameAr: json['name_ar'] as String,
      nameEn: json['name_en'] as String,
      type: json['type'] as String,
      ayatCount: int.parse(json['ayat_count'].toString()),
    );
  }
}
