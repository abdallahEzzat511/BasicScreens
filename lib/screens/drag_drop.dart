import 'package:flutter/material.dart';

class DragDrop extends StatefulWidget {
  const DragDrop({super.key});

  @override
  State<DragDrop> createState() => _DragDropState();
}

class _DragDropState extends State<DragDrop> {
  Color boxColor = Colors.grey;
  bool hasApple = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Drag & Drop Example'),
        backgroundColor: Colors.teal,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Drag the apple to the box below',
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 30),
            Draggable<Icon>(
              data: const Icon(Icons.apple, color: Colors.red, size: 50),
              feedback: const Icon(Icons.apple, color: Colors.red, size: 50),
              childWhenDragging: const Icon(
                Icons.apple_outlined,
                color: Colors.red,
                size: 50,
              ),
              child: const Icon(Icons.apple, color: Colors.red, size: 50),
            ),
            const SizedBox(height: 50),
            GestureDetector(
              onDoubleTap: () {
                setState(() {
                  boxColor = Colors.green;
                  hasApple = false;
                });
              },
              child: DragTarget<Icon>(
                onAcceptWithDetails: (data) {
                  setState(() {
                    boxColor = Colors.grey[400]!;
                    hasApple = true;
                  });
                },
                builder: (context, candidateData, rejectedData) {
                  return Container(
                    width: 180,
                    height: 180,
                    decoration: BoxDecoration(
                      color: boxColor,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          offset: Offset(2, 4),
                        ),
                      ],
                    ),
                    alignment: Alignment.center,
                    child: hasApple
                        ? const Icon(Icons.apple, color: Colors.red, size: 60)
                        : const Text(
                            'Drop Here',
                            style: TextStyle(color: Colors.white, fontSize: 18),
                          ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
