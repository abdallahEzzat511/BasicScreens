import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter_application_1/screens/journal_apps/journal_model.dart';

class JournalHttpService {
  final String baseUrl =
      "https://699c8bd1110b5b738cc30310.mockapi.io/expense/expenses";

  Future<void> addJournal(Journal journal) async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(journal.toJson()),
    );

    if (response.statusCode != 201) {
      throw Exception("Failed to add journal");
    }
  }

  Future<List<Journal>> getJournals() async {
    final response = await http.get(Uri.parse(baseUrl));

    if (response.statusCode == 200) {
      List data = jsonDecode(response.body);
      return data.map((e) => Journal.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch journals");
    }
  }
}
