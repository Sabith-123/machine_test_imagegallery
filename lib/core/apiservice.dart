import 'package:flutter_meachine_text_imagegallery/models/imageModel.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class Apiservice {
  Future<List<Imagemodel>> fetchimage() async {
    final response = await http.get(Uri.parse('https://picsum.photos/v2/list'));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      List<dynamic> fetchdata = data;
      if (fetchdata.isNotEmpty) {
        return fetchdata.map((e) => Imagemodel.formJson(e)).toList();
      } else {
        throw Exception("Failed to load images");
      }
    }
    return [];
  }
}
