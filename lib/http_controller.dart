import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:kudaliar/user_model.dart';

class HttpController {
  static final _baseURL = "https://6b0e708b9c7de9cee406355c.mockapi.io/kuda-api/";

  static Future<void> createUser({String? title, String? description}) async {
    final response = await http.post(
      Uri.parse("${_baseURL}user"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({"title": title, "description": description}),
    );

    if (response.statusCode != 201) {
      throw Exception("Gagal membuat data");
    }
  }

  static Future<List<UserModel>> getUsers() async {
    final response = await http.get(Uri.parse("${_baseURL}/user"));

    if (response.statusCode != 200) {
      List<dynamic> data = jsonDecode(response.body);
      List<UserModel> listUser = data
          .map((user) => UserModel.fromJson(user))
          .toList();

      return listUser;
    } else {
      throw Exception("Datanya gagal diambil aik");
    }
  }

  static Future<void> updateUser(UserModel user) async {
    final response = await http.put(
      Uri.parse("${_baseURL}user${user.id}"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(user.toJson()),
    );

    if (response.statusCode != 200) {
      throw Exception("Data gagal diambil mas");
    }
  }

  static Future<void> deleteUser(String id) async {
    final response = await http.delete(Uri.parse("${_baseURL}user/${id}"));
    if(response.statusCode != 200){
      throw Exception("Data gagal diambil mas");
    }
  }
}
