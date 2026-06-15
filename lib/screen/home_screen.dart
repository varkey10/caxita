import 'package:caxita/bloc/flight_bloc.dart';
import 'package:caxita/bloc/flight_state.dart';
import 'package:caxita/core/core_colors.dart/appcolors.dart';
import 'package:caxita/widgets/home_widgets/filter_sheet.dart';
import 'package:caxita/widgets/home_widgets/flight_app_header.dart';
import 'package:caxita/widgets/home_widgets/flight_bottom_bar.dart';
import 'package:caxita/widgets/home_widgets/flight_card.dart';
import 'package:caxita/widgets/home_widgets/sort_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    context.read<FlightBloc>().loadFlights();
  }

  void _showFilterSheet(BuildContext ctx, FlightLoaded state) {
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: ctx.read<FlightBloc>(),
        child: FilterSheet(state: state),
      ),
    );
  }

  void _showSortSheet(BuildContext ctx, FlightLoaded state) {
    showModalBottomSheet(
      context: ctx,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => BlocProvider.value(
        value: ctx.read<FlightBloc>(),
        child: SortSheet(state: state),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: CaxitaColors.homeBbcolor,
      body: Stack(
        children: [
          Column(
            children: [
              const FlightAppHeader(),
              Expanded(
                child: BlocBuilder<FlightBloc, FlightState>(
                  builder: (ctx, state) {
                    if (state is FlightLoading) {
                      return const Center(
                        child: CircularProgressIndicator(
                          color: CaxitaColors.primary,
                        ),
                      );
                    }
                    if (state is FlightError) {
                      return Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            state.message,
                            textAlign: TextAlign.center,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      );
                    }
                    if (state is FlightLoaded) {
                      final trips = state.displayedTrips;
                      if (trips.isEmpty) {
                        return const Center(child: Text('No Data found.'));
                      }
                      return ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 100),
                        itemCount: trips.length,
                        itemBuilder: (_, i) => FlightCard(trip: trips[i]),
                      );
                    }
                    return const SizedBox.shrink();
                  },
                ),
              ),
            ],
          ),
          Positioned(
            bottom: 30,
            left: 0,
            right: 0,
            child: BlocBuilder<FlightBloc, FlightState>(
              builder: (ctx, state) {
                if (state is! FlightLoaded) {
                  return const SizedBox.shrink();
                }

                return Center(
                  child: FlightBottomBar(
                    onSort: () => _showSortSheet(ctx, state),
                    onFilter: () => _showFilterSheet(ctx, state),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
