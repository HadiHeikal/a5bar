import 'package:flutter/material.dart';
import 'package:loading_animation_widget/loading_animation_widget.dart';
class LoadingSection extends StatelessWidget {
  const LoadingSection();
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 120),
      child: Center(
        child: LoadingAnimationWidget.stretchedDots(
          color: Colors.amber,
          size: 80,
        ),
      ),
    );
  }
}

