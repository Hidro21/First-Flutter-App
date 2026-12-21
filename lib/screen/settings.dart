import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  final Widget bottomNavigationBar;

  const SettingsScreen({super.key, required this.bottomNavigationBar});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const Center(
        child: Text("fill up this page later"),
      ),
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
