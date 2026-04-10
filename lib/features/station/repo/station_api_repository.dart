import 'package:dartz/dartz.dart';
import '../../../core/network/api_client.dart';
import '../../../core/network/app_exception.dart';
import '../../../core/constants/api_constants.dart';
import '../model/station_api_model.dart';

abstract class IStationRepo {
  Future<Either<AppException, Map<String, dynamic>>> getStations({
    String? fuelType,
    int page = 0,
    int size = 10,
  });
  Future<Either<AppException, StationApiModel>> getStationById(String stationId);
}

class StationApiRepository implements IStationRepo {
  @override
  Future<Either<AppException, Map<String, dynamic>>> getStations({
    String? fuelType,
    int page = 0,
    int size = 10,
  }) async {
    // Always send page and size for pagination
    final query = <String, dynamic>{
      'page': page,
      'size': size,
    };
    
    // Add fuelType if provided
    if (fuelType != null && fuelType.isNotEmpty) {
      query['fuelType'] = fuelType;
    }

    print('🌐 API Request: ${ApiConstants.baseUrl}${ApiConstants.stations}');
    print('📝 Query params: $query');

    final result = await ApiClient.get(ApiConstants.stations, query: query);
    
    return result.fold(
      (error) {
        print('❌ API Error: ${error.message}');
        print('❌ Error type: ${error.runtimeType}');
        return Left(error);
      },
      (body) {
        print('✅ API Response received');
        print('📦 Full response body: $body');
        
        final data = body['data'];
        if (data == null) {
          print('⚠️ No data field in response');
          print('📦 Available keys: ${body.keys.toList()}');
          return Right(<String, dynamic>{});
        }
        
        if (data is! Map<String, dynamic>) {
          print('⚠️ Data is not a Map: ${data.runtimeType}');
          return Right(<String, dynamic>{});
        }
        
        print('📊 Data structure: ${data.keys.toList()}');
        if (data.containsKey('content')) {
          final content = data['content'];
          print('📋 Content type: ${content.runtimeType}');
          if (content is List) {
            print('📋 Content has ${content.length} items');
          }
        }
        
        return Right(data);
      },
    );
  }

  @override
  Future<Either<AppException, StationApiModel>> getStationById(String stationId) async {
    final endpoint = '${ApiConstants.stations}/$stationId';
    print('🌐 API Request: Get station by ID: $stationId');
    print('🌐 Full URL: ${ApiConstants.baseUrl}$endpoint');
    
    final result = await ApiClient.get(endpoint);
    
    return result.fold(
      (error) {
        print('❌ API Error: ${error.message}');
        print('❌ Error type: ${error.runtimeType}');
        return Left(error);
      },
      (body) {
        print('✅ Station details received');
        print('📦 Response body: $body');
        final data = body['data'];
        if (data == null || data is! Map<String, dynamic>) {
          print('⚠️ Invalid data structure');
          return const Left(ValidationException('Invalid station data'));
        }
        try {
          final station = StationApiModel.fromJson(data);
          print('✅ Station parsed: ${station.name}');
          return Right(station);
        } catch (e, stackTrace) {
          print('❌ Error parsing station: $e');
          print('Stack trace: $stackTrace');
          return Left(ValidationException('Failed to parse station data: $e'));
        }
      },
    );
  }
}

List<StationApiModel> parseStationList(Map<String, dynamic> data) {
  try {
    print('🔄 Parsing station list...');
    print('📦 Data received: ${data.keys.toList()}');
    
    // Check if data is directly a list (API might return array directly)
    if (data.isEmpty) {
      print('⚠️ Data is empty');
      return [];
    }
    
    final content = data['content'];
    if (content == null) {
      print('⚠️ No content field in data, checking if data itself is the list');
      // Maybe the API returns the list directly without wrapping
      return [];
    }
    
    if (content is! List) {
      print('⚠️ Content is not a List: ${content.runtimeType}');
      return [];
    }
    
    print('📋 Content has ${content.length} items');
    
    final stations = content
        .whereType<Map<String, dynamic>>()
        .map((json) {
          try {
            final station = StationApiModel.fromJson(json);
            print('✅ Parsed station: ${station.name} at ${station.location}');
            return station;
          } catch (e, stackTrace) {
            print('❌ Error parsing station: $e');
            print('📄 Station data: $json');
            print('Stack trace: $stackTrace');
            return null;
          }
        })
        .whereType<StationApiModel>()
        .toList();
    
    print('✅ Successfully parsed ${stations.length} stations');
    return stations;
  } catch (e, stackTrace) {
    print('❌ Error parsing station list: $e');
    print('📦 Data: $data');
    print('Stack trace: $stackTrace');
    return [];
  }
}
