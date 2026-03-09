class PrayerTime {
  final String name;
  final String time;
  final String period; // AM or PM
  final bool isNext;

  PrayerTime({
    required this.name,
    required this.time,
    required this.period,
    this.isNext = false,
  });

  factory PrayerTime.fromJson(String name, String time) {
    // Aladhan returns time in 24h format "04:38"
    // We need to extract period
    final hour = int.parse(time.split(':')[0]);
    final period = hour >= 12 ? 'PM' : 'AM';
    return PrayerTime(
      name: name,
      time: time,
      period: period,
    );
  }
}
