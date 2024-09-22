import 'package:flutter/material.dart';
import 'package:portfolio/desktop/home.dart';

class Device extends StatelessWidget {
  const Device({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          return const DesktopHomeScreen();
        } else if (constraints.maxWidth < 1200) {
          return const DesktopHomeScreen();
        } else {
          return const DesktopHomeScreen();
        }
      },
    );
  }
}
