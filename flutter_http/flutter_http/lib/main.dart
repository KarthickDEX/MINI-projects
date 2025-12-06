import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_http/studentModel.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home:  httpscreen(),
    );
  }
}

class httpscreen extends StatelessWidget {
  const httpscreen({super.key});

 @override
Widget build(BuildContext context) {
  return Scaffold(
    body: FutureBuilder<List<StudentModel>>(
      future: getstudents(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return Center(child: CircularProgressIndicator());
        }

        if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return Center(child: Text("No data found"));
        }

        final students = snapshot.data!;

        return ListView.builder(
          itemCount: students.length,
          itemBuilder: (context, index) {
            final student = students[index];

            return Padding(
              padding: const EdgeInsets.all(12.0),
              child: Text(
                "userid: ${student.userId}\n"
                "id: ${student.id}\n"
                "title: ${student.title}\n"
                "body: ${student.body}\n",
              ),
            );
          },
        );
      },
    ),
  );
}



Future<List<StudentModel>> getstudents() async {
  final url = Uri.parse("https://jsonplaceholder.typicode.com/posts");
  final response = await http.get(url);

  if (response.statusCode == 200) {
    final jsonData = jsonDecode(response.body);
    return jsonData.map<StudentModel>((item)=> StudentModel.fromjson(item)).toList();
  
  } else {
    throw Exception("Failed to load data");
  }
}
}