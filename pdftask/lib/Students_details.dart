import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:open_filex/open_filex.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdftask/pdf/info_pdf.dart';
import 'package:provider/provider.dart';
import 'package:pdftask/models/provider/student_provider.dart';




class StudentsDetails extends StatefulWidget {
   const StudentsDetails({super.key});

  @override
  State<StudentsDetails> createState() => _StudentsDetailsState();
}

class _StudentsDetailsState extends State<StudentsDetails> {


  final TextEditingController nameController = TextEditingController();

  final TextEditingController ageController = TextEditingController();

 final TextEditingController phoneController = TextEditingController();

 final TextEditingController addressController =TextEditingController();

 


  @override
  Widget build(BuildContext context) {
final studentProvider = Provider.of<StudentProvider>(context);
final studentList = studentProvider.students;

    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: const Color.fromARGB(218, 230, 140, 5),
        title: Text("Student's INFO".toUpperCase(),
        style: TextStyle(fontSize: 40,
        fontWeight: FontWeight.bold,
        color: const Color.fromARGB(218, 2, 2, 2)
        ),
        ),
        actions: [
          IconButton(onPressed:() async{
              final provider = Provider.of<StudentProvider>(context, listen: false);
              if(provider.students.isEmpty){  ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text("No students to generate PDF"))
            );
            return;
            };
           final pdfBytes = await generateStudentPdf(provider.students);
           await saveAndOpenPdf(pdfBytes);
          },
          icon: Padding(
            padding: const EdgeInsets.only(top: 10,right: 50,),
            child: Icon(Icons.picture_as_pdf,size: 40,color: const Color.fromARGB(218, 0, 0, 0),),
          ),
          ),
        ],
      ),
      
      body: ListView.builder(
        padding: EdgeInsets.all(30),
        itemCount: studentList.length,
        itemBuilder: (BuildContext context, int index) {
            // final student = studentList[index];
            final Student = studentList[index];
          return ListTile(
            title: Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Text("Student details".toUpperCase(),style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color:const Color.fromARGB(218, 255, 193, 7)),),
            ),
              subtitle: Text(
              "Name: ${Student.name}\n"
                "Age: ${Student.age}\n"
                "Phone: ${Student.phone}\n"
                "Address: ${Student.address}",
                 ),
                 trailing: IconButton(onPressed: (){
                   final provider =
              Provider.of<StudentProvider>(context, listen: false);
              provider.removeStudent(Student);
                 },
                icon: Icon(Icons.delete,color: const Color.fromARGB(218, 255, 193, 7),)),
      
          );
        },
      
      ),
      floatingActionButton: Padding(
        padding: const EdgeInsets.all(30.0),
        child: FloatingActionButton(onPressed: (){
          showDialog(context: context,
          builder:(context){
            return AlertDialog(
              title: Text("Student info :".toUpperCase(),style: TextStyle(fontSize: 20,fontWeight: FontWeight.w500,color: const Color.fromARGB(218, 255, 193, 7)),),
              content: SizedBox(width: 500,
              height: 550,
            
                child: Column(
                  children: [
                 TextField(
                      controller: nameController,
                      decoration: InputDecoration(
                        hint: Text("Name:".toUpperCase(),style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500,color: Colors.white),)

                      ),
                    ),
                    SizedBox(height: 40,),
                    TextField(
                      controller: ageController,
                      decoration: InputDecoration(
                        hint: Text("age:".toUpperCase(),style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500,color: Colors.white),)

                      ),
                    ),
                    SizedBox(height: 40,),
                     TextField(
                      controller: phoneController,
                      decoration: InputDecoration(
                        hint: Text("phone No:".toUpperCase(),style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500,color: Colors.white),)

                      ),

                    ),
                    SizedBox(height: 40,),
                    TextField(
                      controller: addressController,
                      decoration: InputDecoration(
                      hint: Text("Address:".toUpperCase(),style: TextStyle(fontSize: 15,fontWeight: FontWeight.w500,color: Colors.white),)
                      ),
                      maxLines: 5,

                    ),

                    SizedBox(height: 40,),

                   SizedBox(width: 150,height: 60,
                     child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color.fromARGB(218, 255, 193, 7),
                      foregroundColor: Colors.black,

                    ),
                      
                    onPressed: (){
                        final studentProvider =Provider.of<StudentProvider>(context, listen: false);

                      studentProvider.addStudent(
                       Studentsmodel(
                       name: nameController.text,
                       age: ageController.text,
                       phone: phoneController.text,
                       address: addressController.text,
                     ),
                     );

                      nameController.clear();
                      ageController.clear();
                      phoneController.clear();
                      addressController.clear();

                       Navigator.pop(context);


                    }, 
                     child: Text("Save".toUpperCase(),
                     style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,color: const Color.fromARGB(237, 0, 0, 0)
                     ),
                     ),
                     
                     ),
                   ),
                    


                  
                
                  ],
                ),
              ),



            );

          }
           );
        },
        child: Icon(Icons.add),
        ),
      ),
    );

  }

  Future<void> saveAndOpenPdf(Uint8List pdfBytes) async {

  // to save and download
  final directory = await getApplicationDocumentsDirectory();
  final filePath = "${directory.path}/students.pdf";
  final file = File(filePath);
  await file.writeAsBytes(pdfBytes);

  //open pdf
  await OpenFilex.open(filePath);
}
}


