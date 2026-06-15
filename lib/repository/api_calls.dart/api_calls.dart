import 'package:caxita/service/network/network_utils.dart';

class CoxitaApiService {
  final ApiService _apiService = ApiService();

  fetchFlightData() async {
    try {
      var response = await _apiService.getData();
      return response;
    } catch (e) {
      throw Exception('Failed to fetch flight data: ${e.toString()}');
    }
  }
}
