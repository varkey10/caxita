import 'package:caxita/core/core_colors.dart/appcolors.dart';
import 'package:caxita/core/textFields.dart';
import 'package:caxita/widgets/home_widgets/home_widgets.dart';
import 'package:flutter/material.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/splashImg.gif', fit: BoxFit.cover),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),
                  Center(
                    child: Image.asset(
                      'assets/images/Group.png',
                      width: 120,
                      height: 120,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'DISCOVER THE\nWORLD WITH THE\nBEST FLIGHTS',
                    style: CaxitaTextFields.splashmain,
                  ),
                  const SizedBox(height: 28),
                  SubmitButton(
                    backgroundColor: CaxitaColors.buttonColor,
                    label: 'CONTINUE',
                    isLoading: false,
                    shouldwidthConsider: false,
                    onPressed: () {
                      Navigator.pushReplacementNamed(context, '/home');
                    },
                  ),
                  const SizedBox(height: 36),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
