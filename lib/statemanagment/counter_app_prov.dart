import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class CounterAppProv extends StatelessWidget {
  const CounterAppProv({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Counter App"),
        centerTitle: true,
        backgroundColor: Colors.teal,
      ),
      body: Center(
        child: Consumer<CounterProvider>(
          builder: (context, counterProv, child) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "You have pushed the button this many times:",
                  style: TextStyle(fontSize: 16),
                ),
                const SizedBox(height: 20),
                Text(
                  counterProv.count.toString(),
                  style: const TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: counterProv.increment,
                  child: const Text("Increment"),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: counterProv.decrement,
                  child: const Text("Decrement"),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: counterProv.reset,
                  child: const Text("Reset"),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class CounterProvider extends ChangeNotifier {
  int counter = 0;
  int get count => counter;
  void increment() {
    counter++;
    notifyListeners();
  }

  void decrement() {
    counter--;
    notifyListeners();
  }

  void reset() {
    counter = 0;
    notifyListeners();
  }
}
