class StudentModel {
  final int userId;
  final int id;
  final String title;
  final String body;

  StudentModel({
    required this.userId,
    required this.id,
    required this.title,
    required this.body,
  });

  factory StudentModel.fromjson(Map<String, dynamic> json) {
    return StudentModel(
      userId: json['userId'],
      id: json['id'],
      title: json['title'],
      body: json['body'],
    );
  }
}
