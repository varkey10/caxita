import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/flight_trip.dart';
import '../repository/flight_repository.dart';
import 'flight_event.dart';
import 'flight_state.dart';

class FlightBloc extends Bloc<FlightEvent, FlightState> {
  final FlightRepository _repo = FlightRepository();

  FlightBloc() : super(FlightInitial()) {
    on<LoadFlights>(_onLoad);
    on<FilterByAirlines>(_onFilter);
    on<SortFlights>(_onSort);
  }

  Future<void> _onLoad(LoadFlights event, Emitter<FlightState> emit) async {
    emit(FlightLoading());
    try {
      final trips = await _repo.getFlights();
      final airlines = trips
          .map((t) => t.airlineName)
          .where((n) => n.isNotEmpty)
          .toSet()
          .toList()
        ..sort();
      emit(FlightLoaded(
        allTrips: trips,
        displayedTrips: trips,
        airlines: airlines,
      ));
    } catch (e) {
      emit(FlightError('Failed to load flights: ${e.toString()}'));
    }
  }

  void _onFilter(FilterByAirlines event, Emitter<FlightState> emit) {
    final current = state;
    if (current is! FlightLoaded) return;

    final filtered = event.airlines.isEmpty
        ? current.allTrips
        : current.allTrips
            .where((t) => event.airlines.contains(t.airlineName))
            .toList();

    final sorted = _applySort(
      filtered,
      current.sortField,
      current.sortAscending,
    );

    emit(current.copyWith(
      displayedTrips: sorted,
      selectedAirlines: event.airlines,
    ));
  }

  void _onSort(SortFlights event, Emitter<FlightState> emit) {
    final current = state;
    if (current is! FlightLoaded) return;

    final sorted = _applySort(
      current.displayedTrips,
      event.field,
      event.ascending,
    );

    emit(current.copyWith(
      displayedTrips: sorted,
      sortField: event.field,
      sortAscending: event.ascending,
    ));
  }

  List<FlightTrip> _applySort(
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
          final aMin = _totalMinutes(a);
          final bMin = _totalMinutes(b);
          cmp = aMin.compareTo(bMin);
        case 'price':
          cmp = a.total.compareTo(b.total);
        default:
          cmp = 0;
      }
      return ascending ? cmp : -cmp;
    });
    return list;
  }

  int _totalMinutes(FlightTrip trip) {
    if (trip.journeys.isEmpty) return 0;
    final j = trip.journeys.first;
    return j.durationHours * 60 + j.durationMinutes;
  }
}
