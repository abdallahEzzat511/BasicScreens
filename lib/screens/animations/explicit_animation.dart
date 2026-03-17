import 'dart:math';
import 'package:flutter/material.dart';

class SpaceScreen extends StatefulWidget {
  const SpaceScreen({super.key});

  @override
  State<SpaceScreen> createState() => _SpaceScreenState();
}

class _SpaceScreenState extends State<SpaceScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  bool isForward = true;
  bool isPlaying = true;
  bool showText = false;
  bool isEarthBig = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void reverseDirection() {
    setState(() {
      isForward = !isForward;
    });
  }

  void togglePlay() {
    setState(() {
      if (isPlaying) {
        _controller.stop();
      } else {
        _controller.repeat();
      }
      isPlaying = !isPlaying;
    });
  }

  void toggleText() {
    setState(() {
      showText = !showText;
    });
  }

  void toggleEarthSize() {
    setState(() {
      isEarthBig = !isEarthBig;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.asset(
              'assets/images/animations/WhatsApp Image 2026-03-01 at 10.33.05 PM.jpeg',
              fit: BoxFit.cover,
            ),
          ),
          Center(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                double direction = isForward ? 1 : -1;
                double angle = direction * _controller.value * 2 * pi;
                double radius = 130;
                double earthX = radius * cos(angle);
                double earthY = radius * sin(angle);
                double greenX = radius * cos(angle + pi);
                double greenY = radius * sin(angle + pi);
                return Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 120,
                      height: 120,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: RadialGradient(
                          colors: [Colors.orange, Colors.red],
                        ),
                      ),
                      child: Icon(
                        Icons.wb_sunny,
                        color: Colors.yellow,
                        size: 50,
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(earthX, earthY),
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 400),
                        width: isEarthBig ? 80 : 50,
                        height: isEarthBig ? 80 : 50,
                        child: ClipOval(
                          child: Image.asset(
                            'assets/images/animations/WhatsApp Image 2026-03-01 at 10.33.06 PM.jpeg',
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(greenX, greenY),
                      child: Container(
                        width: 30,
                        height: 30,
                        decoration: BoxDecoration(
                          color: Colors.green,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
          if (showText)
            Positioned(
              bottom: 140,
              left: 0,
              right: 0,
              child: Center(
                child: Container(
                  padding: EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    "Earth and another planet orbit around the Sun.",
                    style: TextStyle(color: Colors.white),
                  ),
                ),
              ),
            ),
          Positioned(
            bottom: 40,
            left: 0,
            right: 0,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                FloatingActionButton(
                  mini: true,
                  onPressed: reverseDirection,
                  child: Icon(Icons.refresh),
                ),
                FloatingActionButton(
                  mini: true,
                  onPressed: togglePlay,
                  child: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                ),
                FloatingActionButton(
                  mini: true,
                  onPressed: toggleText,
                  child: Icon(Icons.info),
                ),
                FloatingActionButton(
                  mini: true,
                  onPressed: toggleEarthSize,
                  child: Icon(Icons.zoom_in),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
