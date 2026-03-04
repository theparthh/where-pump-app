class SlotModel {
  final String id;
  final String startTime;
  final String endTime;
  final bool isBooked;
  final int pumpNumber;

  SlotModel({
    required this.id,
    required this.startTime,
    required this.endTime,
    this.isBooked = false,
    required this.pumpNumber,
  });

  String get timeRange => '$startTime - $endTime';

  SlotModel copyWith({
    String? id,
    String? startTime,
    String? endTime,
    bool? isBooked,
    int? pumpNumber,
  }) {
    return SlotModel(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      isBooked: isBooked ?? this.isBooked,
      pumpNumber: pumpNumber ?? this.pumpNumber,
    );
  }
}
