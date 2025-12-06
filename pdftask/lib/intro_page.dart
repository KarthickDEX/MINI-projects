import 'package:flutter/material.dart';
import 'package:pdftask/button_components/mybutton.dart';

class IntroPage extends StatelessWidget {
   IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.note,
            size: 120,
            color: Colors.amber
            
            ),
            Text("files".toUpperCase(),
            style: TextStyle(fontSize: 60,
            fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10,),
            Text("Your PDFs.one click away",
            style: TextStyle(fontSize:20,fontWeight: FontWeight.w400,color: Colors.amber),
            ),
            SizedBox(height: 10),
            //button
            Mybutton(onTap: () =>Navigator.pushNamed(context, '/students_page') ,
            child: Icon(Icons.rocket_launch,color: Colors.amber,)),
          
          
            
  
          ],
          
        ),
      ),

    );
  }
}

