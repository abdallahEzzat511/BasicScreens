import 'package:flutter/material.dart';

class AnimationContainerScreen extends StatefulWidget {
  const AnimationContainerScreen({super.key});

  @override
  State<AnimationContainerScreen> createState() =>
      AnimationContainerScreenState();
}

class AnimationContainerScreenState extends State<AnimationContainerScreen> {
  // double width = 100;
  // double height = 100;
  // Color color = Colors.teal;
  double opacity = 1.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Animation Container'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // children: [
          // AnimatedContainer(
          //   curve: Curves.fastOutSlowIn,
          //   duration: const Duration(seconds: 1),
          //   width: width,
          //   height: height,
          //   color: color,
          //   alignment: Alignment.center,
          //   child: Text(
          //     'Width: ${width.toInt()} \nHeight: ${height.toInt()}',
          //     style: const TextStyle(color: Colors.white),
          //     textAlign: TextAlign.center,
          //   ),
          // ),
          // const SizedBox(width: 20),
          // ElevatedButton(
          //   onPressed: () {
          //     setState(() {
          //       if (width < 150) {
          //         width += 50;
          //         color = Colors.red;
          //       } else if (width < 250 || height < 250) {
          //         width = width + 50 <= 250 ? width + 50 : 250;
          //         height = height + 50 <= 250 ? height + 50 : 250;
          //         color = Colors.blue;
          //       } else {
          //         width = 100;
          //         height = 100;
          //         color = Colors.teal;
          //       }
          //     });
          // },
          // child: const Text('Animate'),
          // ),
          // ],
          children: [
            AnimatedOpacity(
              opacity: opacity,
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeInOut,
              child: Column(
                children: [
                  Icon(Icons.flutter_dash, size: 150, color: Colors.blue),
                  const SizedBox(height: 20),
                  const Text(
                    'Hello Flutter',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.teal,
                    ),
                  ),
                  SizedBox(height: 20),
                  ElevatedButton(
                    onPressed: () {
                      setState(() {
                        opacity = opacity == 0 ? 1 : 0;
                      });
                    },
                    child: Text('Reset Animatation'),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Slider(
              value: opacity,
              onChanged: (value) {
                setState(() {
                  opacity = value;
                });
              },
              min: 0,
              max: 1,
            ),
          ],
        ),
      ),
    );
  }
}
