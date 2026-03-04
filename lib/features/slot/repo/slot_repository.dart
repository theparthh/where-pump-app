import '../model/slot_model.dart';

class SlotRepository {
  /// Generate dummy time slots for a day in 10-minute intervals
  static List<SlotModel> generateDummySlots({int pumpNumber = 1}) {
    final List<SlotModel> slots = [];
    final startHour = 6; // 6 AM
    final endHour = 22; // 10 PM

    int slotId = 1;

    for (int hour = startHour; hour < endHour; hour++) {
      for (int minute = 0; minute < 60; minute += 10) {
        final startTime = _formatTime(hour, minute);
        final endMinute = minute + 10;
        final endHour = endMinute >= 60 ? hour + 1 : hour;
        final adjustedEndMinute = endMinute >= 60 ? 0 : endMinute;
        final endTime = _formatTime(endHour, adjustedEndMinute);

        // Randomly mark some slots as booked (for demo)
        final isBooked = (slotId % 7 == 0 || slotId % 11 == 0);

        slots.add(
          SlotModel(
            id: 'slot_${pumpNumber}_$slotId',
            startTime: startTime,
            endTime: endTime,
            isBooked: isBooked,
            pumpNumber: pumpNumber,
          ),
        );

        slotId++;
      }
    }

    return slots;
  }

  /// Get slots for multiple pumps
  static Map<int, List<SlotModel>> getSlotsForAllPumps(int pumpCount) {
    final Map<int, List<SlotModel>> pumpSlots = {};

    for (int i = 1; i <= pumpCount; i++) {
      pumpSlots[i] = generateDummySlots(pumpNumber: i);
    }

    return pumpSlots;
  }

  /// Get available slots only
  static List<SlotModel> getAvailableSlots(List<SlotModel> slots) {
    return slots.where((slot) => !slot.isBooked).toList();
  }

  /// Format time helper
  static String _formatTime(int hour, int minute) {
    final period = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final displayMinute = minute.toString().padLeft(2, '0');
    return '$displayHour:$displayMinute $period';
  }
}
