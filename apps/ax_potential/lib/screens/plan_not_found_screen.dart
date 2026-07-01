import 'package:flutter/material.dart';

class PlanNotFoundScreen extends StatelessWidget {
  const PlanNotFoundScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Text('Plan Not Found :('),
      ),
    );
  }
}
