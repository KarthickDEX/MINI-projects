import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:notepad_app/models/note_model.dart';

class CreateNote extends StatefulWidget {
  const CreateNote({super.key,required this.onNewNoteCreated});
  final Function(Note) onNewNoteCreated;

  @override
  State<CreateNote> createState() => _CreateNoteState();
}

class _CreateNoteState extends State<CreateNote> {
  final titleController = TextEditingController();
  final bodyController = TextEditingController();
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _focusNode.requestFocus();
    });
  }



  @override
  Widget build(BuildContext context) {
    return RawKeyboardListener(
      focusNode: _focusNode,
      autofocus: true,
      onKey: (RawKeyEvent event) {
        if(event is RawKeyDownEvent){
          if(event.isControlPressed && 
          event.logicalKey == LogicalKeyboardKey.keyF){
              if (titleController.text.isEmpty || bodyController.text.isEmpty) return;
          final note = Note(
            title: titleController.text,
            body: bodyController.text,
          );

          
          widget.onNewNoteCreated(note);
          Navigator.of(context).pop(); 
            


          } 
        }
        
      },
      child: Scaffold(
      
        appBar: AppBar(
          backgroundColor: Colors.orange,
          centerTitle: true,
          title: Text("new notes".toUpperCase(),style: TextStyle(color: const Color.fromARGB(255, 0, 0, 0),fontSize: 40,fontWeight: FontWeight.bold
          ),
          ),
          ),
          body: Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              children: [
                TextFormField(
                  controller: titleController,
                  style: TextStyle(fontSize: 28),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Title"
                  ),
                ),
                SizedBox(height: 10,),
                TextFormField(
                  maxLines:18,
                  controller: bodyController,
                  style: TextStyle(fontSize: 18),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    hintText: "Your Story"
                  ),
                ),
              ],
            ),
          ),
          floatingActionButton: FloatingActionButton(
          onPressed: (){
            if(titleController.text.isEmpty){
              return;
            }
            if(bodyController.text.isEmpty){
              return;
            }
            final note=Note(
              title: titleController.text,
              body: bodyController.text,
            );
            widget.onNewNoteCreated(note);
            Navigator.of(context).pop();
          },
          child: const Icon(Icons.save),
          ),
        ),
    );
  }
}