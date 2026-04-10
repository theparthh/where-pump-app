import '../model/slot_model.dart';

enum SlotStatus { initial, loading, success, failure }

class SlotState {
  final SlotStatus status;
  final List<SlotModel> slots;
  final String? errorMessage;

  const SlotState({
    this.status = SlotStatus.initial,
    this.slots = const [],
    this.errorMessage,
  });

  bool get isLoading => status == SlotStatus.loading;
  bool get isSuccess => status == SlotStatus.success;
  bool get isFailure => status == SlotStatus.failure;

  SlotState copyWith({
    SlotStatus? status,
    List<SlotModel>? slots,
    String? errorMessage,
  }) {
    return SlotState(
      status: status ?? this.status,
      slots: slots ?? this.slots,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
