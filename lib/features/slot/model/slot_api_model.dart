class SlotApiModel {
  final String id;
  final String stationId;
  final String date;
  final String time;
  final String status;
  final String? bookedBy;

  SlotApiModel({
    required this.id,
    required this.stationId,
    required this.date,
    required this.time,
    required this.status,
    this.bookedBy,
  });

  factory SlotApiModel.fromJson(Map<String, dynamic> json) => SlotApiModel(
        id: json['id']?.toString() ?? '',
        stationId: json['stationId']?.toString() ?? '',
        date: json['date']?.toString() ?? '',
        time: json['time']?.toString() ?? '',
        status: json['status']?.toString() ?? 'Available',
        bookedBy: json['bookedBy']?.toString(),
      );

  bool get isAvailable => status.toLowerCase() == 'available';
}
