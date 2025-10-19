import 'package:flutter/material.dart';
import 'package:navigation/models/scol_list.dart';
import 'package:navigation/util/dbuse.dart';
import 'package:navigation/ui/students_screen.dart';
import 'package:navigation/ui/scol_list_dialog.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
 @override
 Widget build(BuildContext context) {
  return MaterialApp(
   title: 'Classes List',
   theme: ThemeData(
    primarySwatch: Colors.blue,
   ),
   home: ShList(),
  );
 }
}

class ShList extends StatefulWidget {
 @override
 _ShListState createState() => _ShListState();
}

class _ShListState extends State<ShList> {
 List<ScolList> scolList = [];
 dbuse helper = dbuse();
 ScolListDialog? dialog;

 @override
 void initState() {
  dialog = ScolListDialog();
  super.initState();
 }

 @override
 Widget build(BuildContext context) {
  showData();

  return Scaffold(
   appBar: AppBar(
    title: Text('Class list'),
   ),
   body: ListView.builder(
    itemCount: scolList.length,
    itemBuilder: (BuildContext context, int index) {
     return Dismissible(
      key: Key(scolList[index].nomClass),
      onDismissed: (direction) {
       String strName = scolList[index].nomClass;
       helper.deleteList(scolList[index]);
       setState(() {
        scolList.removeAt(index);
       });
       ScaffoldMessenger.of(context).showSnackBar(
           SnackBar(content: Text("$strName deleted"))
       );
      },
      child: ListTile(
       onTap: () {
        Navigator.push(
         context,
         MaterialPageRoute(
             builder: (context) => StudentsScreen(scolList[index])
         ),
        );
       },
       title: Text(scolList[index].nomClass),
       leading: CircleAvatar(
        child: Text(scolList[index].codClass.toString()),
       ),
       trailing: IconButton(
        icon: Icon(Icons.edit),
        onPressed: () {
         showDialog(
             context: context,
             builder: (BuildContext context) =>
                 dialog!.buildDialog(context, scolList[index], false)
         );
        },
       ),
      ),
     );
    },
   ),
   floatingActionButton: FloatingActionButton(
    onPressed: () {
     showDialog(
      context: context,
      builder: (BuildContext context) =>
          dialog!.buildDialog(context, ScolList(0, '', 0), true),
     );
    },
    child: Icon(Icons.add),
    backgroundColor: Colors.pink,
   ),
  );
 }

 Future showData() async {
  await helper.openDb();
  scolList = await helper.getClasses();
  setState(() {
   scolList = scolList;
  });
 }
}