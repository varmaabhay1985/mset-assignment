import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mset_application_app/resources/color_manager.dart';
import 'package:mset_application_app/resources/styles_manager.dart';

class SpinningTextAnimation extends StatefulWidget {
  SpinningTextAnimation({super.key});

  @override
  _SpinningTextAnimationState createState() => _SpinningTextAnimationState();
}

class _SpinningTextAnimationState extends State<SpinningTextAnimation>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    // Bounce in & out using Curves
    _scaleAnimation = CurvedAnimation(
      parent: _controller,
      curve: Curves.bounceInOut,
    );

    // Repeat forever
    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scaleAnimation,
      child: SvgPicture.asset(
        'assets/images/mset.svg', // your SVG path
        width: 100,
        height: 100,
        colorFilter: const ColorFilter.mode(Colors.orange, BlendMode.srcIn),
      ),
    );
  }
}
