import 'package:flutter/material.dart';
import '../models/list_etudiants.dart';
import '../util/dbuse.dart';

class ListStudentDialog {
  final txtNom = TextEditingController();
  final txtPrenom = TextEditingController();
  final txtdatNais = TextEditingController();

  Widget buildAlert(BuildContext context, ListEtudiants student, bool isNew) {
    dbuse helper = dbuse();
    helper.openDb();

    if (!isNew) {
      txtNom.text = student.nom;
      txtPrenom.text = student.prenom;
      txtdatNais.text = student.datNais;
    }

    return AlertDialog(
      title: Text((isNew) ? 'New Student' : 'Edit Student'),
      shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(30.0)
      ),
      content: SingleChildScrollView(
        child: Column(
          children: <Widget>[
            TextField(
                controller: txtNom,
                decoration: InputDecoration(hintText: 'Last Name')
            ),
            TextField(
              controller: txtPrenom,
              decoration: InputDecoration(hintText: 'First Name'),
            ),
            TextField(
              controller: txtdatNais,
              decoration: InputDecoration(hintText: 'Birth Date (DD-MM-YYYY)'),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              child: Text('Save Student'),
              onPressed: () {
                student.nom = txtNom.text;
                student.prenom = txtPrenom.text;
                student.datNais = txtdatNais.text;
                helper.insertEtudiants(student);
                Navigator.pop(context);
              },
            )
          ],
        ),
      ),
    );
  }
}