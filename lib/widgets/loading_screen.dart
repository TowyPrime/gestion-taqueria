import 'package:flutter/material.dart';

class LoadingScreen extends StatelessWidget {
  const LoadingScreen({super.key});

  @override
  Widget build(Object context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
