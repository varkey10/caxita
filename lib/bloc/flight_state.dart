import '../model/flight_trip.dart';

abstract class FlightState {}

class FlightInitial extends FlightState {}

class FlightLoading extends FlightState {}

class FlightLoaded extends FlightState {
  final List<FlightTrip> allTrips;
  final List<FlightTrip> displayedTrips;
  final List<String> airlines;
  final List<String> selectedAirlines;
  final String? sortField;
  final bool sortAscending;

  FlightLoaded({
    required this.allTrips,
    required this.displayedTrips,
    required this.airlines,
    this.selectedAirlines = const [],
    this.sortField,
    this.sortAscending = true,
  });

  FlightLoaded copyWith({
    List<FlightTrip>? displayedTrips,
    List<String>? selectedAirlines,
    String? sortField,
    bool? sortAscending,
    bool clearSort = false,
  }) {
    return FlightLoaded(
      allTrips: allTrips,
      airlines: airlines,
      displayedTrips: displayedTrips ?? this.displayedTrips,
      selectedAirlines: selectedAirlines ?? this.selectedAirlines,
      sortField: clearSort ? null : (sortField ?? this.sortField),
      sortAscending: sortAscending ?? this.sortAscending,
    );
  }
}

class FlightError extends FlightState {
  final String message;
  FlightError(this.message);
}
