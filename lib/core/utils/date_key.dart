/// Immutable local calendar date (`YYYY-MM-DD`) free from UTC/DST drift.
class DateKey implements Comparable<DateKey> {
  const DateKey(this.year, this.month, this.day);

  factory DateKey.fromDateTime(DateTime dt) {
    return DateKey(dt.year, dt.month, dt.day);
  }

  factory DateKey.fromYmd(String ymd) {
    final parts = ymd.split('-');
    if (parts.length != 3) {
      throw FormatException('Invalid YYYY-MM-DD date string: $ymd');
    }
    return DateKey(
      int.parse(parts[0]),
      int.parse(parts[1]),
      int.parse(parts[2]),
    );
  }

  final int year;
  final int month;
  final int day;

  /// Converts to local [DateTime] at midnight (or given minutes since midnight).
  DateTime toLocalDateTime([int minutesSinceMidnight = 0]) {
    return DateTime(year, month, day, 0, minutesSinceMidnight);
  }

  /// ISO weekday: 1 = Monday .. 7 = Sunday.
  int get weekday => DateTime(year, month, day).weekday;

  DateKey addDays(int days) {
    final dt = DateTime(year, month, day + days);
    return DateKey(dt.year, dt.month, dt.day);
  }

  int differenceInDays(DateKey other) {
    final a = DateTime.utc(year, month, day);
    final b = DateTime.utc(other.year, other.month, other.day);
    return a.difference(b).inDays;
  }

  String toYmd() {
    final y = year.toString().padLeft(4, '0');
    final m = month.toString().padLeft(2, '0');
    final d = day.toString().padLeft(2, '0');
    return '$y-$m-$d';
  }

  @override
  int compareTo(DateKey other) {
    if (year != other.year) return year.compareTo(other.year);
    if (month != other.month) return month.compareTo(other.month);
    return day.compareTo(other.day);
  }

  bool operator <(DateKey other) => compareTo(other) < 0;
  bool operator <=(DateKey other) => compareTo(other) <= 0;
  bool operator >(DateKey other) => compareTo(other) > 0;
  bool operator >=(DateKey other) => compareTo(other) >= 0;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is DateKey &&
          year == other.year &&
          month == other.month &&
          day == other.day;

  @override
  int get hashCode => Object.hash(year, month, day);

  @override
  String toString() => toYmd();
}
