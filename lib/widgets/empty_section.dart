import 'package:flutter/material.dart';

class EmptySection extends StatelessWidget {
  const EmptySection({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 120),
      child: Center(
        child: Text('No articles found', style: TextStyle(fontSize: 16)),
      ),
    );
  }
}