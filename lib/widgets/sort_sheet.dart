import 'package:caxita/bloc/flight_bloc.dart';
import 'package:caxita/bloc/flight_event.dart';
import 'package:caxita/bloc/flight_state.dart';
import 'package:caxita/core/core_colors.dart/appcolors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SortSheet extends StatefulWidget {
  final FlightLoaded state;
  const SortSheet({super.key, required this.state});

  @override
  State<SortSheet> createState() => _SortSheetState();
}

class _SortSheetState extends State<SortSheet> {
  String? _field;
  bool _ascending = true;

  static const _options = [
    ('airline', 'Airline'),
    ('duration', 'Duration'),
    ('price', 'Price'),
  ];

  @override
  void initState() {
    super.initState();
    _field = widget.state.sortField;
    _ascending = widget.state.sortAscending;
  }

  void _apply() {
    if (_field != null) {
      context
          .read<FlightBloc>()
          .add(SortFlights(field: _field!, ascending: _ascending));
    }
    Navigator.pop(context);
  }

  void _reset() => setState(() {
        _field = null;
        _ascending = true;
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Header
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 16, 16),
            child: Row(
              children: [
                const Expanded(
                  child: Text(
                    'Sort Flight By',
                    textAlign: TextAlign.center,
                    style:
                        TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: Container(
                    width: 28,
                    height: 28,
                    decoration: const BoxDecoration(
                      color: CaxitaColors.buttonColor,
                      shape: BoxShape.circle,
                    ),
                    child:
                        const Icon(Icons.close, color: Colors.white, size: 16),
                  ),
                ),
              ],
            ),
          ),
          // Sort options
          ..._options.map((opt) {
            final (key, label) = opt;
            final isActive = _field == key;
            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 20, vertical: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          label,
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: isActive
                                ? FontWeight.w600
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                      SortArrowBtn(
                        icon: Icons.keyboard_arrow_up_rounded,
                        active: isActive && _ascending,
                        onTap: () => setState(() {
                          _field = key;
                          _ascending = true;
                        }),
                      ),
                      const SizedBox(width: 6),
                      SortArrowBtn(
                        icon: Icons.keyboard_arrow_down_rounded,
                        active: isActive && !_ascending,
                        onTap: () => setState(() {
                          _field = key;
                          _ascending = false;
                        }),
                      ),
                    ],
                  ),
                ),
                const Divider(height: 1, indent: 20, endIndent: 20),
              ],
            );
          }),
          const SizedBox(height: 16),
          // Buttons
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _reset,
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: CaxitaColors.buttonColor),
                      foregroundColor: CaxitaColors.buttonColor,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text('Reset',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _apply,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: CaxitaColors.buttonColor,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text('Done',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class SortArrowBtn extends StatelessWidget {
  final IconData icon;
  final bool active;
  final VoidCallback onTap;
  const SortArrowBtn({
    super.key,
    required this.icon,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: active ? CaxitaColors.buttonColor : const Color(0xFFEEEEEE),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 20,
          color: active ? Colors.white : Colors.black45,
        ),
      ),
    );
  }
}
