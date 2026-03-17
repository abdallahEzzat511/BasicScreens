import 'package:flutter/material.dart';

class PuzzlePage extends StatefulWidget {
  const PuzzlePage({super.key});

  @override
  State<PuzzlePage> createState() => _PuzzlePageState();
}

class _PuzzlePageState extends State<PuzzlePage> {
  final List<int> initialTiles = [1, 5, 8, 4, 7, 3, 6, 0, 2];
  late List<int> tiles;
  String hintText = "Tap a tile to select";
  int? selectedIndex;
  @override
  void initState() {
    super.initState();
    tiles = List.from(initialTiles);
  }

  void resetGame() {
    setState(() {
      tiles = List.from(initialTiles);
      hintText = "Tap a tile to select";
      selectedIndex = null;
    });
  }

  bool isSolved() {
    for (int i = 0; i < tiles.length; i++) {
      if (tiles[i] != i) return false;
    }
    return true;
  }

  void swapTiles(int from, int to) {
    setState(() {
      final temp = tiles[from];
      tiles[from] = tiles[to];
      tiles[to] = temp;
      hintText = "Move another tile";
      selectedIndex = null;
    });

    if (isSolved()) {
      hintText = "Solved 🎉";
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Puzzel Solved 🎉")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Tile Swap Puzzle"),
        centerTitle: true,
        actions: [IconButton(icon: Icon(Icons.refresh), onPressed: resetGame)],
      ),
      body: Column(
        children: [
          const SizedBox(height: 16),
          Text(hintText, style: TextStyle(fontSize: 16)),
          const SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(20),
              itemCount: tiles.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                final tile = tiles[index];
                final isSelected = selectedIndex == index;
                return DragTarget<int>(
                  onAcceptWithDetails: (fromIndex) {
                    // swapTiles(fromIndex, index);
                  },
                  builder: (context, candidateData, rejectedData) {
                    return Draggable<int>(
                      data: index,
                      feedback: SizedBox(),
                      childWhenDragging: buildTile(tile, selected: isSelected),
                      onDragStarted: () {
                        setState(() {
                          selectedIndex = index;
                        });
                      },
                      onDragEnd: (_) {
                        setState(() {
                          selectedIndex = null;
                        });
                      },
                      child: GestureDetector(
                        onTapDown: (_) {
                          setState(() {
                            selectedIndex = index;
                          });
                        },
                        child: buildTile(tile, selected: isSelected),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTile(int tile, {bool selected = false}) {
    return Container(
      decoration: BoxDecoration(
        color: selected ? Colors.green : Colors.blue,
        borderRadius: BorderRadius.circular(12),
      ),
      alignment: Alignment.center,
      child: Text(
        tile.toString(),
        style: TextStyle(
          color: Colors.white,
          fontSize: 28,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
