import 'dart:typed_data';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:pdftask/models/provider/student_provider.dart';

Future<Uint8List> generateStudentPdf(List<Studentsmodel> students) async {
  final pdf = pw.Document();

  pdf.addPage(
    pw.Page(
      build: (context) {
        return pw.Column(
          crossAxisAlignment: pw.CrossAxisAlignment.start,
          children: [
            pw.Text("STUDENT DETAILS", style: pw.TextStyle(fontSize: 22, fontWeight: pw.FontWeight.bold)),
            pw.SizedBox(height: 20),

            ...students.map((student) => pw.Container(
                  margin: pw.EdgeInsets.only(bottom: 12),
                  padding: pw.EdgeInsets.all(8),
                  decoration: pw.BoxDecoration(
                    border: pw.Border.all(color: PdfColors.black),
                  ),
                  child: pw.Column(
                    crossAxisAlignment: pw.CrossAxisAlignment.start,
                    children: [
                      pw.Text("Name: ${student.name}"),
                      pw.Text("Age: ${student.age}"),
                      pw.Text("Phone: ${student.phone}"),
                      pw.Text("Address: ${student.address}"),
                    ],
                  ),
                )),
          ],
        );
      },
    ),
  );
   return pdf.save();
}
