import 'package:caxita/core/core_colors.dart/appcolors.dart';
import 'package:caxita/core/textFields.dart';
import 'package:caxita/model/flight_trip.dart';
import 'package:flutter/material.dart';

class FlightCard extends StatelessWidget {
  final FlightTrip trip;
  const FlightCard({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.07),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          ...trip.journeys.asMap().entries.map(
            (e) => Column(
              children: [
                FlightJourneyRow(journey: e.value),
                if (e.key < trip.journeys.length - 1)
                  const Divider(height: 1, indent: 16, endIndent: 16),
              ],
            ),
          ),
          FlightPriceRow(trip: trip),
        ],
      ),
    );
  }
}

class FlightJourneyRow extends StatelessWidget {
  final FlightJourney journey;
  const FlightJourneyRow({super.key, required this.journey});

  @override
  Widget build(BuildContext context) {
    if (journey.segments.isEmpty) return const SizedBox.shrink();
    final first = journey.segments.first;
    final last = journey.segments.last;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          AirlineBadge(code: first.airlineCode, name: first.airlineName),
          const SizedBox(width: 12),
          TimePort(
            label: 'Departure',
            time: first.departureTimeStr,
            code: first.departureCode,
            align: CrossAxisAlignment.start,
          ),
          Expanded(
            child: RouteMiddle(
              transit: journey.transitCode,
              duration: journey.durationText,
            ),
          ),
          TimePort(
            label: 'Arrival',
            time: last.arrivalTimeStr,
            code: last.arrivalCode,
            align: CrossAxisAlignment.end,
          ),
        ],
      ),
    );
  }
}

class AirlineBadge extends StatelessWidget {
  final String code;
  final String name;

  static String _assetPath(String iata) =>
      'assets/airlines/${iata.toUpperCase()}.png';

  static String _cdnUrl(String iata) =>
      'https://pics.avs.io/100/60/${iata.toUpperCase()}.png';

  const AirlineBadge({super.key, required this.code, required this.name});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 56,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 52,
            height: 32,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: const Color(0xFFE0E0E0)),
            ),
            clipBehavior: Clip.antiAlias,
            // 1️⃣ Try local asset → 2️⃣ fall back to CDN → 3️⃣ fall back to text
            child: Image.asset(
              _assetPath(code),
              fit: BoxFit.contain,
              errorBuilder: (_, __, ___) => Image.network(
                _cdnUrl(code),
                fit: BoxFit.contain,
                loadingBuilder: (_, child, progress) => progress == null
                    ? child
                    : const Center(
                        child: SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(strokeWidth: 1.5),
                        ),
                      ),
                errorBuilder: (_, __, ___) => Center(
                  child: Text(
                    code,
                    style: const TextStyle(
                      color: CaxitaColors.primary,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 3),
          Text(
            name.length > 8 ? '${name.substring(0, 7)}.' : name,
            style: const TextStyle(fontSize: 8, color: Colors.grey),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ],
      ),
    );
  }
}

class TimePort extends StatelessWidget {
  final String label;
  final String time;
  final String code;
  final CrossAxisAlignment align;
  const TimePort({
    super.key,
    required this.label,
    required this.time,
    required this.code,
    required this.align,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: align,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: const TextStyle(fontSize: 10, color: Color(0xFF9E9E9E)),
        ),
        Text(
          time,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A2E),
          ),
        ),
        Text(
          code,
          style: const TextStyle(
            fontSize: 13,
            color: Color(0xFF666666),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}

class RouteMiddle extends StatelessWidget {
  final String? transit;
  final String duration;
  const RouteMiddle({super.key, this.transit, required this.duration});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (transit != null) Text(transit!, style: CaxitaTextFields.transit),
        Row(
          children: [
            Expanded(child: CustomPaint(painter: DottedLinePainter())),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 2),
              child: ImageIcon(
                AssetImage('assets/images/fontisto_plane.png'),
                size: 16,
                color: CaxitaColors.buttonColor,
              ),
            ),
          ],
        ),
        Text(
          duration,
          style: const TextStyle(fontSize: 9, color: Color(0xFF9E9E9E)),
        ),
      ],
    );
  }
}

class DottedLinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFBDBDBD)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    const dashWidth = 4.0;
    const dashSpace = 3.0;
    double x = 0;
    final y = size.height / 2;
    while (x < size.width) {
      canvas.drawLine(Offset(x, y), Offset(x + dashWidth, y), paint);
      x += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(_) => false;
}

class FlightPriceRow extends StatelessWidget {
  final FlightTrip trip;
  const FlightPriceRow({super.key, required this.trip});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            trip.refundLabel,
            style: TextStyle(
              fontSize: 12,
              color: trip.isRefundable ? Colors.green : Colors.red,
              fontWeight: FontWeight.w500,
            ),
          ),
          Text(
            '${trip.currency} ${trip.total.toStringAsFixed(3)}',
            style: CaxitaTextFields.tripcurrency,
          ),
        ],
      ),
    );
  }
}
