import 'package:caxita/model/flight_trip.dart';
import 'package:sqflite/sqflite.dart';
import 'database_helper.dart';

class FlightDao {
  final _db = DatabaseHelper();

  Future<bool> hasCache() async {
    final db = await _db.database;
    final count = Sqflite.firstIntValue(
      await db.rawQuery('SELECT COUNT(*) FROM flight_trips'),
    );
    return (count ?? 0) > 0;
  }

  Future<void> saveTrips(List<FlightTrip> trips) async {
    final db = await _db.database;
    await db.transaction((txn) async {
      await txn.delete('flight_segments');
      await txn.delete('flight_journeys');
      await txn.delete('flight_trips');

      for (final trip in trips) {
        await txn.insert(
          'flight_trips',
          {
            'trip_key': trip.tripKey,
            'total': trip.total,
            'currency': trip.currency,
            'is_refundable': trip.isRefundable ? 1 : 0,
            'refund_label': trip.refundLabel,
          },
          conflictAlgorithm: ConflictAlgorithm.replace,
        );

        for (final journey in trip.journeys) {
          final journeyId = await txn.insert('flight_journeys', {
            'trip_key': trip.tripKey,
            'duration_hours': journey.durationHours,
            'duration_minutes': journey.durationMinutes,
          });

          for (final seg in journey.segments) {
            await txn.insert('flight_segments', {
              'journey_id': journeyId,
              'airline_name': seg.airlineName,
              'airline_code': seg.airlineCode,
              'departure_code': seg.departureCode,
              'departure_time': seg.departureTime?.toIso8601String(),
              'arrival_code': seg.arrivalCode,
              'arrival_time': seg.arrivalTime?.toIso8601String(),
            });
          }
        }
      }
    });
  }

  Future<List<FlightTrip>> getTrips() async {
    final db = await _db.database;

    final tripRows = await db.query('flight_trips');
    final List<FlightTrip> result = [];

    for (final tripRow in tripRows) {
      final tripKey = tripRow['trip_key'] as String;

      final journeyRows = await db.query(
        'flight_journeys',
        where: 'trip_key = ?',
        whereArgs: [tripKey],
      );

      final List<FlightJourney> journeys = [];
      for (final jRow in journeyRows) {
        final journeyId = jRow['id'] as int;

        final segRows = await db.query(
          'flight_segments',
          where: 'journey_id = ?',
          whereArgs: [journeyId],
        );

        final segments = segRows.map((s) => FlightSegment(
              airlineName: s['airline_name'] as String,
              airlineCode: s['airline_code'] as String,
              departureCode: s['departure_code'] as String,
              departureTime: s['departure_time'] != null
                  ? DateTime.tryParse(s['departure_time'] as String)
                  : null,
              arrivalCode: s['arrival_code'] as String,
              arrivalTime: s['arrival_time'] != null
                  ? DateTime.tryParse(s['arrival_time'] as String)
                  : null,
            )).toList();

        journeys.add(FlightJourney(
          durationHours: jRow['duration_hours'] as int,
          durationMinutes: jRow['duration_minutes'] as int,
          segments: segments,
        ));
      }

      result.add(FlightTrip(
        tripKey: tripKey,
        total: (tripRow['total'] as num).toDouble(),
        currency: tripRow['currency'] as String,
        isRefundable: (tripRow['is_refundable'] as int) == 1,
        refundLabel: tripRow['refund_label'] as String,
        journeys: journeys,
      ));
    }

    return result;
  }
}
