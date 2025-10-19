import 'package:flutter/material.dart';
import 'package:navigation/util/dbuse.dart';
import '../models/scol_list.dart';

class ScolListDialog {
  final txtNonClass = TextEditingController();
  final txtNbreEtud = TextEditingController();

  Widget buildDialog(BuildContext context, ScolList list, bool isNew) {
    dbuse helper = dbuse();

    if (!isNew) {
      txtNonClass.text = list.nomClass;
      txtNbreEtud.text = list.nbreEtud.toString();
    }

    return AlertDialog(
      title: Text((isNew) ? 'New Class' : 'Edit Class'),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0)
      ),
      content: SingleChildScrollView(
        child: Column(
            children: <Widget>[
              TextField(
                  controller: txtNonClass,
                  decoration: InputDecoration(hintText: 'Class Name')
              ),
              TextField(
                controller: txtNbreEtud,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(hintText: 'Number of Students'),
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text('Save Class'),
                onPressed: () {
                  list.nomClass = txtNonClass.text;
                  list.nbreEtud = int.parse(txtNbreEtud.text);
                  helper.insertClass(list);
                  Navigator.pop(context);
                },
              ),
            ]
        ),
      ),
    );
  }
}