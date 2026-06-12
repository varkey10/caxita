abstract class FlightEvent {}

class LoadFlights extends FlightEvent {}

class FilterByAirlines extends FlightEvent {
  final List<String> airlines; // empty = show all
  FilterByAirlines(this.airlines);
}

class SortFlights extends FlightEvent {
  final String field;     // 'airline' | 'duration' | 'price'
  final bool ascending;
  SortFlights({required this.field, required this.ascending});
}
