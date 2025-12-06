import 'package:flutter/material.dart';
import 'package:notepad_app/models/note_model.dart';

class NoteView extends StatelessWidget {
   const NoteView({super.key, required this.note, required this.index, required this.onNoteDeleted});
  final Note note;
  final int index;
  final Function(int) onNoteDeleted;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor:Color.fromARGB(255, 244, 142, 41),
        centerTitle: true,
        title: Text("new note".toUpperCase(), style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0),fontSize: 40,fontWeight: FontWeight.bold
        ),
        ),
        actions: [
          IconButton(
          onPressed:(){
            showDialog(context: context, 
            builder: (context){
              return AlertDialog(
                title: Text("Delete this ?"),
                content: Text("Note ${note.title}will be deleted"),
                actions: [
                  TextButton(onPressed:(){
                   Navigator.of(context).pop();
                   onNoteDeleted(index);
                   Navigator.of(context).pop();
                  }, 
                  child: Text("Delete")
                  ),
                  TextButton(onPressed:(){
                    Navigator.of(context).pop();

                  }, 
                  child: Text("Cancel"))
                ],
              );
            }
          );
          },
          icon:Icon(Icons.delete)
          ),
        ],
      ),
      body: Padding(padding: EdgeInsets.all(10.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            note.title,
            style: TextStyle(
              fontSize: 26
            ),
          ),
          SizedBox(height: 10,),
          Text(
            note.body,
            style: TextStyle(
              fontSize: 18
            ),
          ),
        ],
      ),
      ),
    );
  }
}

// newnote create and it will delete