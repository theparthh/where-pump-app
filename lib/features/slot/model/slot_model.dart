import 'slot_api_model.dart';

class SlotModel {
  final String id;
  final String startTime;
  final String endTime;
  final bool isBooked;
  final int pumpNumber;
  final String? date;
  final String? stationId;

  SlotModel({
    required this.id,
    required this.startTime,
    required this.endTime,
    this.isBooked = false,
    required this.pumpNumber,
    this.date,
    this.stationId,
  });

  String get timeRange => '$startTime - $endTime';

  /// Parse time string (HH:mm or HH:mm:ss) and format to 12-hour with AM/PM
  static String _formatTo12Hour(String time24) {
    try {
      // Handle both HH:mm and HH:mm:ss formats
      final parts = time24.split(':');
      if (parts.isEmpty) return time24;

      int hour = int.tryParse(parts[0]) ?? 0;
      int minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;

      final period = hour >= 12 ? 'PM' : 'AM';
      final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      final displayMinute = minute.toString().padLeft(2, '0');

      return '$displayHour:$displayMinute $period';
    } catch (e) {
      return time24;
    }
  }

  /// Calculate end time by adding 15 minutes to start time
  static String _calculateEndTime(String startTime24) {
    try {
      final parts = startTime24.split(':');
      if (parts.isEmpty) return startTime24;

      int hour = int.tryParse(parts[0]) ?? 0;
      int minute = parts.length > 1 ? (int.tryParse(parts[1]) ?? 0) : 0;

      // Add 15 minutes
      minute += 15;
      if (minute >= 60) {
        hour += 1;
        minute -= 60;
      }
      if (hour >= 24) {
        hour -= 24;
      }

      return '${hour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')}';
    } catch (e) {
      return startTime24;
    }
  }

  factory SlotModel.fromApi(SlotApiModel api) {
    final startTime24 = api.time;
    final endTime24 = _calculateEndTime(startTime24);

    return SlotModel(
      id: api.id,
      startTime: _formatTo12Hour(startTime24),
      endTime: _formatTo12Hour(endTime24),
      isBooked: !api.isAvailable,
      pumpNumber: 1,
      date: api.date,
      stationId: api.stationId,
    );
  }

  SlotModel copyWith({
    String? id,
    String? startTime,
    String? endTime,
    bool? isBooked,
    int? pumpNumber,
    String? date,
    String? stationId,
  }) {
    return SlotModel(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      isBooked: isBooked ?? this.isBooked,
      pumpNumber: pumpNumber ?? this.pumpNumber,
      date: date ?? this.date,
      stationId: stationId ?? this.stationId,
    );
  }
}
