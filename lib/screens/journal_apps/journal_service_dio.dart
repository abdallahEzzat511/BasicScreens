import 'package:dio/dio.dart';
import 'package:flutter_application_1/screens/journal_apps/journal_model.dart';

class JournalDioService {
  final Dio dio = Dio();

  final String baseUrl =
      "https://699c8bd1110b5b738cc30310.mockapi.io/expense/expenses";

  Future<void> addJournal(Journal journal) async {
    final response = await dio.post(baseUrl, data: journal.toJson());

    if (response.statusCode != 201) {
      throw Exception("Failed to add journal");
    }
  }

  Future<List<Journal>> getJournals() async {
    final response = await dio.get(baseUrl);

    if (response.statusCode == 200) {
      List data = response.data;
      return data.map((e) => Journal.fromJson(e)).toList();
    } else {
      throw Exception("Failed to fetch journals");
    }
  }
}
