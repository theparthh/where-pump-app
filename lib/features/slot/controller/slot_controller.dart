import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../model/slot_model.dart';
import '../repo/slot_api_repository.dart';
import '../state/slot_state.dart';

final slotRepoProvider = Provider<ISlotRepo>((_) => SlotApiRepository());

final slotControllerProvider =
    StateNotifierProvider.autoDispose<SlotController, SlotState>(
  (ref) => SlotController(ref.read(slotRepoProvider)),
);

class SlotController extends StateNotifier<SlotState> {
  final ISlotRepo _repo;

  SlotController(this._repo) : super(const SlotState());

  Future<void> loadSlots(String stationId, {String? date}) async {
    state = state.copyWith(status: SlotStatus.loading);
    final result = await _repo.getSlots(stationId, date: date);
    result.fold(
      (e) => state = state.copyWith(
        status: SlotStatus.failure,
        errorMessage: e.message.isNotEmpty ? e.message : 'Failed to load slots',
      ),
      (apiSlots) {
        final slots = apiSlots.map(SlotModel.fromApi).toList();
        state = state.copyWith(status: SlotStatus.success, slots: slots);
      },
    );
  }
}
