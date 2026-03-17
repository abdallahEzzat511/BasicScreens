import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/journal_apps/journal_service_dio.dart';
import 'package:flutter_application_1/screens/journal_apps/journal_model.dart';
import 'package:flutter_application_1/screens/journal_apps/journal_service_http.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final titleController = TextEditingController();
  final contentController = TextEditingController();

  final httpService = JournalHttpService();
  final dioService = JournalDioService();

  List<Journal> journals = [];

  Future<void> fetchJournals() async {
    final data = await httpService.getJournals();
    setState(() {
      journals = data;
    });
  }

  Future<void> addWithHttp() async {
    final journal = Journal(
      title: titleController.text,
      content: contentController.text,
      date: DateTime.now().toString(),
    );

    await httpService.addJournal(journal);
    fetchJournals();
  }

  Future<void> addWithDio() async {
    final journal = Journal(
      title: titleController.text,
      content: contentController.text,
      date: DateTime.now().toString(),
    );

    await dioService.addJournal(journal);
    fetchJournals();
  }

  @override
  void initState() {
    super.initState();
    fetchJournals();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Journal App")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              decoration: InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: contentController,
              decoration: InputDecoration(labelText: "Content"),
            ),
            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: addWithHttp,
              child: Text("Add Using HTTP"),
            ),

            ElevatedButton(onPressed: addWithDio, child: Text("Add Using DIO")),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: journals.length,
                itemBuilder: (context, index) {
                  final journal = journals[index];
                  return Card(
                    child: ListTile(
                      title: Text(journal.title),
                      subtitle: Text(journal.content),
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
