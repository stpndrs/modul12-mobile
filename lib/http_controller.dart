import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:mod12_103082430002/user_model.dart';

class HttpController {
  static final String _baseUrl = "https://6b0e712a9c7de9cee40637b6.mockapi.io/api/";

  // CRUD
  static Future<void> createUser({String? title, String? description}) async {
    final response = await http.post(
      Uri.parse("${_baseUrl}users"),
      headers: {
        "Content-Type": "application/json"
      },
      body:
        jsonEncode({
          "title": title,
          "description": description
        })
      
    );

    if (response.statusCode != 201) {
      throw new Exception('Gagal membuat data pengguna');
    }
  }

  static Future<List<UserModel>> getUsers() async {
    final response = await http.get(
      Uri.parse("${_baseUrl}users"),
    );

    if (response.statusCode == 200) {
      List<dynamic> data = jsonDecode(response.body);
      List<UserModel> listUser = data.map(
          (user) => UserModel.fromJson(user)
      ).toList();

      return listUser;
    } else {
      throw new Exception('Datanya gagal diambil mas');
    }
  }

  static Future<void> updateUser(UserModel user) async {
    final response = await http.put(
      Uri.parse("${_baseUrl}users/${user.id}"),
      headers: {
        "Content-Type": "application/json"
      },
      body: jsonEncode(user.toJson())
    );
    if (response.statusCode != 200) {
      throw new Exception('Update data gagal mas');
    }
  }

  static Future<void> deleteUser(String id) async {
    final response = await http.delete(
      Uri.parse("${_baseUrl}users/${id}"),
    );

    if (response.statusCode != 200) {
      throw new Exception("Datanya gagal dihapus mas");
    }
  }
}