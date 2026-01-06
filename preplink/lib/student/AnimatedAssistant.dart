import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';

class AnimatedAssistant extends StatefulWidget {
  const AnimatedAssistant({super.key});

  @override
  State<AnimatedAssistant> createState() => _AnimatedAssistantState();
}

class _AnimatedAssistantState extends State<AnimatedAssistant>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<Offset> _moveAnimation;
//final FlutterTts flutterTts = FlutterTts();
  @override
  void initState() {
    super.initState(
       
    );

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.2).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _moveAnimation = Tween<Offset>(
      begin: const Offset(0, 0),
      end: const Offset(0, -0.05),
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _moveAnimation,
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: Image.asset(
          "assets/images/assistant.png",
          height: 150, // increased size
          width: 145,
        ),
      ),
    );
  }
}
