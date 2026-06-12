import 'package:caxita/bloc/flight_bloc.dart';
import 'package:caxita/bloc/flight_state.dart';
import 'package:caxita/core/core_colors.dart/appcolors.dart';
import 'package:caxita/core/textFields.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FlightAppHeader extends StatelessWidget {
  const FlightAppHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FlightBloc, FlightState>(
      builder: (_, state) {
        final count = state is FlightLoaded ? state.allTrips.length : 0;
        final trip = state is FlightLoaded && state.allTrips.isNotEmpty
            ? state.allTrips.first
            : null;
        final from = trip?.departureCode ?? '---';
        final to = trip?.arrivalCode ?? '---';

        return Container(
          color: CaxitaColors.homeBarcolor,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Column(
                children: [
                  Row(
                    children: [
                      const Icon(Icons.arrow_back, color: Colors.white),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(from, style: CaxitaTextFields.appHeadersub),
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 8),
                              child: FlightDottedArrow(),
                            ),
                            Text(to, style: CaxitaTextFields.appHeadersub),
                          ],
                        ),
                      ),
                      Image.asset("assets/images/basil_edit-outline.png"),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '17 October  |  2 Travellers  |  $count Flights',
                    style: const TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class FlightDottedArrow extends StatelessWidget {
  const FlightDottedArrow({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ...List.generate(
          6,
          (_) => Container(
            width: 4,
            height: 2,
            margin: const EdgeInsets.symmetric(horizontal: 1.5),
            color: Colors.white54,
          ),
        ),
        Image.asset('assets/images/fontisto_plane.png', width: 16, height: 16),
        ...List.generate(
          6,
          (_) => Container(
            width: 4,
            height: 2,
            margin: const EdgeInsets.symmetric(horizontal: 1.5),
            color: Colors.white54,
          ),
        ),
      ],
    );
  }
}
