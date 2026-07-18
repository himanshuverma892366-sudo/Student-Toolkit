import 'package:flutter/material.dart';

class AnimatedToolCard extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;

  const AnimatedToolCard({
    super.key,
    required this.child,
    required this.onTap,
  });

  @override
  State<AnimatedToolCard> createState() => _AnimatedToolCardState();
}

class _AnimatedToolCardState extends State<AnimatedToolCard> {
  double scale = 1.0;

  void animateTap() async {
    setState(() {
      scale = 0.94;
    });

    await Future.delayed(const Duration(milliseconds: 100));

    setState(() {
      scale = 1.0;
    });

    await Future.delayed(const Duration(milliseconds: 100));

    widget.onTap();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: scale,
      duration: const Duration(milliseconds: 100),
      curve: Curves.easeInOut,
      child: InkWell(
        borderRadius: BorderRadius.circular(25),
        onTap: animateTap,
        child: widget.child,
      ),
    );
  }
}