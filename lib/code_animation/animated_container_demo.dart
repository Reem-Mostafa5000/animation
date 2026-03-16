import 'package:flutter/material.dart';

class AnimatedContainerDemo extends StatefulWidget {
  const AnimatedContainerDemo({super.key});

  @override
  State<AnimatedContainerDemo> createState() => _AnimatedContainerDemoState();
}

class _AnimatedContainerDemoState extends State<AnimatedContainerDemo> {
  bool clicked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: GestureDetector(
          onTap: () => setState(() {
            clicked = !clicked;
          }),
          child: AnimatedContainer(
            duration: Duration(seconds: 2),
            width: clicked ? 250 : 150,
            height: clicked ? 250 : 150,

            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(clicked ? 250 : 15),
              color: clicked ? Colors.amber : Colors.blue,
            ),
            child: Center(
              child: Text(
                textAlign: TextAlign.center,
                clicked ? "Clicked" : "Not Clicked",
                style: TextStyle(fontSize: clicked ? 20 : 18),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
