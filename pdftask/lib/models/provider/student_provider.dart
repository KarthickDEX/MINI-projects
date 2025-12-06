import 'package:flutter/material.dart';

class StudentProvider with ChangeNotifier{
   final List<Studentsmodel> _students = [];
  List<Studentsmodel> get students => _students;

  void addStudent(Studentsmodel student) {
    _students.add(student);
    notifyListeners();
}
void removeStudent(Studentsmodel student){
  _students.remove(student);
  notifyListeners();
}

}

class Studentsmodel {
  final String name;
  final String age;
  final String phone;
  final String address;

  Studentsmodel({
    required this.name,
    required this.age,
    required this.address,
    required this.phone

  });


}

