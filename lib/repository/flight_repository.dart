import 'package:dio/dio.dart';
import '../model/flight_trip.dart';
import '../service/sqlite/flight_dao.dart';

class FlightRepository {
  final FlightDao _dao = FlightDao();
  final Dio _dio = Dio(BaseOptions(
    connectTimeout: const Duration(seconds: 15),
    receiveTimeout: const Duration(seconds: 30),
  ));

  static const String _flightUrl = 'http://103.214.233.90/result.json';

  Future<List<FlightTrip>> getFlights() async {
    if (await _dao.hasCache()) {
      return _dao.getTrips();
    }

    final response = await _dio.get<Map<String, dynamic>>(_flightUrl);
    final rawTrips = response.data!['Data']?['FlightTrips'] as List? ?? [];
    final trips = rawTrips
        .map((t) => FlightTrip.fromJson(t as Map<String, dynamic>))
        .toList();

    await _dao.saveTrips(trips);
    return trips;
  }
}
