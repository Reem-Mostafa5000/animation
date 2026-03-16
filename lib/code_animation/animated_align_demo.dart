import 'package:flutter/material.dart';

class AnimatedAlignDemo extends StatefulWidget {
  const AnimatedAlignDemo({super.key});

  @override
  State<AnimatedAlignDemo> createState() => _AnimatedAlignDemoState();
}

class _AnimatedAlignDemoState extends State<AnimatedAlignDemo> {
  bool isTop = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animated Align Demo")),
      body: Center(
        child: GestureDetector(
          onTap: () {
            setState(() {
              isTop = !isTop;
            });
          },
          child: Container(
            height: 250,
            width: 200,
            decoration: BoxDecoration(
              color: Colors.grey.shade300,
              borderRadius: BorderRadius.circular(12),
            ),
            child: AnimatedAlign(
              alignment:
                  isTop ? Alignment.topCenter : Alignment.bottomCenter,
              duration: const Duration(seconds: 1),
              curve: Curves.easeInOut, 
              child: AnimatedContainer(
                duration: const Duration(seconds: 1),
                width: 80,
                height: 80,
                decoration: BoxDecoration(
                  color: isTop ? Colors.orange : Colors.blue,
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}