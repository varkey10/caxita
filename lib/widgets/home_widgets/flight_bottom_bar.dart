import 'package:caxita/core/core_colors.dart/appcolors.dart';
import 'package:caxita/core/textFields.dart';
import 'package:flutter/material.dart';

class FlightBottomBar extends StatelessWidget {
  final VoidCallback onSort;
  final VoidCallback onFilter;

  const FlightBottomBar({
    super.key,
    required this.onSort,
    required this.onFilter,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 56,
      width: 220,
      decoration: BoxDecoration(
        color: CaxitaColors.buttonColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: onSort,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(14),
                bottomLeft: Radius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                 Image(image: AssetImage('assets/images/Vector (1).png'), width: 18, height: 18),
                  SizedBox(width: 6),
                  Text('Sort', style: CaxitaTextFields.sortfilter),
                ],
              ),
            ),
          ),

          Container(width: 1, height: 24, color: Colors.white38),

          Expanded(
            child: InkWell(
              onTap: onFilter,
              borderRadius: const BorderRadius.only(
                topRight: Radius.circular(14),
                bottomRight: Radius.circular(14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
              Image(image: AssetImage('assets/images/Vector.png'), width: 18, height: 18),
                  SizedBox(width: 6),
                  Text('Filter', style: CaxitaTextFields.sortfilter),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
