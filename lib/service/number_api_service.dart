import 'package:http/http.dart' as http;
import 'package:flutter_application_1/models/number.dart';

class NumberApiService {
  final http.Client client;

  NumberApiService({required this.client});

  Future<Number> getNumberFact(int number) async {
    final response = await client.get(
      Uri.https('numbersapi.com', '/$number', {'json': 'true'}),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      return Number.fromJson(response.body);
    } else {
      throw Exception('Failed to load number');
    }
  }
}
