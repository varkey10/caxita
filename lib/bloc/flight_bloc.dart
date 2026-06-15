import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/flight_trip.dart';
import '../repository/CoxitaapiCalls.dart';
import 'flight_state.dart';

class FlightBloc extends Cubit<FlightState> {
  final CoxitaapiCalls _repo = CoxitaapiCalls();

  FlightBloc() : super(FlightInitial());

  Future<void> loadFlights() async {
    emit(FlightLoading());
    try {
      final response = await _repo.fetchFlightData();
      print(response);
      final rawTrips = response['Data']['FlightTrips'] as List? ?? [];
      final trips = rawTrips.map((e) => FlightTrip.fromJson(e)).toList();
      final airlines =
          trips
              .map((t) => t.airlineName)
              .where((n) => n.isNotEmpty)
              .toSet()
              .toList()
            ..sort();
      emit(
        FlightLoaded(
          allTrips: trips,
          displayedTrips: trips,
          airlines: airlines,
        ),
      );
    } catch (e) {
      emit(FlightError('Failed to load flights: ${e.toString()}'));
      print("ll");
      print(e);
    }
  }

  void filterByAirlines(List<String> airlines) {
    try {
      final current = state;
      if (current is! FlightLoaded) return;

      final filtered = airlines.isEmpty
          ? current.allTrips
          : current.allTrips
                .where((t) => airlines.contains(t.airlineName))
                .toList();

      emit(
        current.copyWith(
          displayedTrips: applySort(
            filtered,
            current.sortField,
            current.sortAscending,
          ),
          selectedAirlines: airlines,
        ),
      );
    } catch (e) {}
  }

  void sortFlights(String field, bool ascending) {
    final current = state;
    if (current is! FlightLoaded) return;

    emit(
      current.copyWith(
        displayedTrips: applySort(current.displayedTrips, field, ascending),
        sortField: field,
        sortAscending: ascending,
      ),
    );
  }

  List<FlightTrip> applySort(
    List<FlightTrip> trips,
    String? field,
    bool ascending,
  ) {
    if (field == null) return trips;
    final list = List<FlightTrip>.from(trips);
    list.sort((a, b) {
      int cmp;
      switch (field) {
        case 'airline':
          cmp = a.airlineName.compareTo(b.airlineName);
        case 'duration':
          cmp = totalMinutes(a).compareTo(totalMinutes(b));
        case 'price':
          cmp = a.total.compareTo(b.total);
        default:
          cmp = 0;
      }
      return ascending ? cmp : -cmp;
    });
    return list;
  }

  int totalMinutes(FlightTrip trip) {
    if (trip.journeys.isEmpty) return 0;
    final j = trip.journeys.first;
    return j.durationHours * 60 + j.durationMinutes;
  }

  List<(String, String)> options = [
    ('airline', 'Airline'),
    ('duration', 'Duration'),
    ('price', 'Price'),
  ];
}
