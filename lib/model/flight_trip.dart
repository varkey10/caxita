class FlightTrip {
  final String tripKey;
  final double total;
  final String currency;
  final bool isRefundable;
  final String refundLabel;
  final List<FlightJourney> journeys;

  const FlightTrip({
    required this.tripKey,
    required this.total,
    required this.currency,
    required this.isRefundable,
    required this.refundLabel,
    required this.journeys,
  });

  factory FlightTrip.fromJson(Map<String, dynamic> json) {
    final fares = json['AdditionalFares'] as List?;
    final fare0 = (fares != null && fares.isNotEmpty)
        ? fares[0] as Map<String, dynamic>
        : null;
    final refInfo = fare0?['RefundInfo'] as Map<String, dynamic>?;
    final fareDetails = json['FareDetails'] as Map<String, dynamic>?;

    return FlightTrip(
      tripKey: json['FlightTripKey']?.toString() ?? '',
      total: double.tryParse(fareDetails?['Total']?.toString() ?? '0') ?? 0,
      currency: fareDetails?['Currency']?.toString() ?? 'KWD',
      isRefundable: fare0?['IsRefundable'] == true,
      refundLabel: refInfo?['Name']?.toString() ?? 'Non Refundable',
      journeys: ((json['FlightJourneys'] as List?) ?? [])
          .map((j) => FlightJourney.fromJson(j as Map<String, dynamic>))
          .toList(),
    );
  }

  String get airlineName =>
      journeys.isNotEmpty && journeys[0].segments.isNotEmpty
          ? journeys[0].segments[0].airlineName
          : '';

  String get departureCode =>
      journeys.isNotEmpty && journeys[0].segments.isNotEmpty
          ? journeys[0].segments.first.departureCode
          : '';

  String get arrivalCode =>
      journeys.isNotEmpty && journeys[0].segments.isNotEmpty
          ? journeys[0].segments.last.arrivalCode
          : '';
}

class FlightJourney {
  final int durationHours;
  final int durationMinutes;
  final List<FlightSegment> segments;

  const FlightJourney({
    required this.durationHours,
    required this.durationMinutes,
    required this.segments,
  });

  String get durationText {
    final h = durationHours.toString().padLeft(2, '0');
    final m = durationMinutes.toString().padLeft(2, '0');
    return '${h}H:${m}M';
  }

  String? get transitCode =>
      segments.length > 1 ? segments.first.arrivalCode : null;

  factory FlightJourney.fromJson(Map<String, dynamic> json) {
    final jt = json['JourneyTime'] as Map<String, dynamic>?;
    return FlightJourney(
      durationHours: (jt?['Hours'] as num?)?.toInt() ?? 0,
      durationMinutes: (jt?['Minutes'] as num?)?.toInt() ?? 0,
      segments: ((json['FlightItems'] as List?) ?? [])
          .map((i) => FlightSegment.fromJson(i as Map<String, dynamic>))
          .toList(),
    );
  }
}

class FlightSegment {
  final String airlineName;
  final String airlineCode;
  final String departureCode;
  final DateTime? departureTime;
  final String arrivalCode;
  final DateTime? arrivalTime;

  const FlightSegment({
    required this.airlineName,
    required this.airlineCode,
    required this.departureCode,
    this.departureTime,
    required this.arrivalCode,
    this.arrivalTime,
  });

  factory FlightSegment.fromJson(Map<String, dynamic> json) {
    final info = json['FlightInfo'] as Map<String, dynamic>?;
    final nameLoc = info?['Name'] as Map<String, dynamic>?;
    final dep = json['Departure'] as Map<String, dynamic>?;
    final arr = json['Arrival'] as Map<String, dynamic>?;
    return FlightSegment(
      airlineName: nameLoc?['en']?.toString() ?? '',
      airlineCode: info?['Code']?.toString() ?? '',
      departureCode: dep?['AirportCode']?.toString() ?? '',
      departureTime: DateTime.tryParse(dep?['DateTime']?.toString() ?? ''),
      arrivalCode: arr?['AirportCode']?.toString() ?? '',
      arrivalTime: DateTime.tryParse(arr?['DateTime']?.toString() ?? ''),
    );
  }

  String _fmt(DateTime? dt) {
    if (dt == null) return '--:--';
    return '${dt.hour.toString().padLeft(2, '0')}:${dt.minute.toString().padLeft(2, '0')}';
  }

  String get departureTimeStr => _fmt(departureTime);
  String get arrivalTimeStr => _fmt(arrivalTime);
}
