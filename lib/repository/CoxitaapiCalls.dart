import 'package:caxita/repository/api_calls.dart/api_calls.dart';

class CoxitaapiCalls {
  final CoxitaApiService _obj = CoxitaApiService();
  Future<dynamic> fetchFlightData() => _obj.fetchFlightData();
}
