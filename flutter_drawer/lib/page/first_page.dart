import 'package:flutter/material.dart';

class Firstpage extends StatelessWidget {
  const Firstpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, backgroundColor:Color.fromARGB(216, 137, 8, 8),title: Text("firstpage".toUpperCase(),style: TextStyle(color: const Color.fromARGB(230, 239, 221, 16)),
      ),
      ),
      drawer:Drawer(backgroundColor: const Color.fromARGB(208, 129, 16, 29),
      child: Column(
        children: [
          DrawerHeader(
          child:Icon(Icons.favorite,color: Colors.amber,size: 40,),

          ),
          ListTile(
            leading: Icon(Icons.home,color: Colors.amber,),
            title: Text("HOME".toUpperCase(),style:TextStyle(fontSize: 20,fontWeight:FontWeight.bold)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context,'/homepage');
              
            },
          ),
          ListTile(
            leading: Icon(Icons.settings,color: Colors.amber,),
            title: Text("Settings".toUpperCase(),style:TextStyle(fontSize: 20,fontWeight:FontWeight.bold)),
            onTap: () {
              Navigator.pop(context);
              Navigator.pushNamed(context,'/settingpage');
              
            },
          )

        ],
      ),
      ),
    );
  }
}