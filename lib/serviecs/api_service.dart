import 'dart:convert';
import 'dart:developer';
import 'package:http/http.dart' as http;
import 'package:intershipapp/models/activity_model.dart';

class ApiService {
  static Future<List<ActivityModel>> fetchActivities(int start) async {
    final response = await http.get(
      Uri.parse('https://dummyjson.com/products?skip=$start&limit=15'),
    );

    print(response.statusCode);

    if (response.statusCode == 200) {
      final Map<String, dynamic> decoded = jsonDecode(response.body);

      List data = decoded['products']; // 👈 IMPORTANT

      return data.map((e) => ActivityModel.fromJson(e)).toList();
    } else {
      throw Exception("Failed to load data");
    }
  }
}
