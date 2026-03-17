import 'package:flutter/material.dart';

class CrossFadeScreen extends StatefulWidget {
  const CrossFadeScreen({super.key});

  @override
  State<CrossFadeScreen> createState() => _CrossFadeScreenState();
}

class _CrossFadeScreenState extends State<CrossFadeScreen> {
  bool showMore = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedCrossFade(
              duration: const Duration(milliseconds: 500),
              crossFadeState: showMore
                  ? CrossFadeState.showSecond
                  : CrossFadeState.showFirst,
              firstChild: _buildSmallCard(),
              secondChild: _buildLargeCard(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.purple,
                elevation: 3,
              ),
              onPressed: () {
                setState(() {
                  showMore = !showMore;
                });
              },
              child: Text(showMore ? "Show Less" : "Show More"),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSmallCard() {
    return Container(
      width: 200,
      height: 70,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.lightBlue,
        borderRadius: BorderRadius.circular(15),
      ),
      child: const Text(
        "Flutter",
        style: TextStyle(color: Colors.white, fontSize: 20),
      ),
    );
  }

  Widget _buildLargeCard() {
    return Container(
      width: 260,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.teal,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: const Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            "Flutter Framework",
            style: TextStyle(color: Colors.white, fontSize: 18),
          ),
          SizedBox(height: 10),
          Text(
            "Build beautiful native apps for iOS & Android from a single codebase.",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
