import 'package:flutter/material.dart';
import 'control_screen.dart';

// Legacy route retained temporarily, but IP setup is no longer part of navigation.
class ConnectScreen extends StatelessWidget {
  const ConnectScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const ControlScreen();
  }
}
