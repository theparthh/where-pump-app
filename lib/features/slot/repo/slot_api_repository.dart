import 'package:dartz/dartz.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/app_exception.dart';
import '../../../core/constants/api_constants.dart';
import '../model/slot_api_model.dart';

abstract class ISlotRepo {
  Future<Either<AppException, List<SlotApiModel>>> getSlots(String stationId, {String? date});
}

class SlotApiRepository implements ISlotRepo {
  @override
  Future<Either<AppException, List<SlotApiModel>>> getSlots(
      String stationId, {String? date}) async {
    final query = <String, dynamic>{};
    if (date != null) query['date'] = date;

    final result = await ApiClient.get(
      ApiConstants.stationSlots(stationId),
      query: query.isNotEmpty ? query : null,
    );

    return result.fold(
      Left.new,
      (body) {
        final list = body['data'] as List<dynamic>? ?? [];
        final slots = list
            .whereType<Map<String, dynamic>>()
            .map(SlotApiModel.fromJson)
            .toList();
        return Right(slots);
      },
    );
  }
}
