import 'dart:convert';

import 'package:http/http.dart' as http;

Future<List<dynamic>> fetchUsers() async {
  final url = Uri.parse("https://dev-secondary-api.spanner.work/key/get-customers");

  final headers = {
    'api-key': '1342879f4978e5580d0e8105f76b28c9b7e5e423015d609013f453554e38fd3d',
    'Content-Type': 'application/json'
  };

  final body = json.encode({
    "skip": 0,
    "limit": 500,
    "company_id": "651154f3a97824b88a8fbb79"
  });

  final response = await http.post(url, headers: headers, body: body);


  print("STATUS CODE: ${response.statusCode}");
  print("RAW RESPONSE: ${response.body}");

  if (response.statusCode == 200) {
    final decoded = json.decode(response.body);

    return decoded["data"] ?? ["customers"] ?? [];
  } else {
    throw Exception("Failed to fetch users. Reason: ${response.body}");
  }
}

