              import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class QuestionnaireScreens extends StatefulWidget {
  @override
  _QuestionnaireScreensState createState() => _QuestionnaireScreensState();
}

class _QuestionnaireScreensState extends State<QuestionnaireScreens> {
  final _formKey = GlobalKey<FormState>();
  // Beispiel-Fragebogenfelder
  String name = '';
  int age = 18;
  String email = '';
  String interests = '';
  double capital = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('LifeHustlers Fragebogen'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                decoration: InputDecoration(labelText: 'Name'),
                onSaved: (value) => name = value ?? '',
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Alter'),
                keyboardType: TextInputType.number,
                onSaved: (value) => age = int.tryParse(value ?? '18') ?? 18,
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'E-Mail'),
                keyboardType: TextInputType.emailAddress,
                onSaved: (value) => email = value ?? '',
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Bitte E-Mail eingeben';
                  }
                  if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                    return 'Bitte gültige E-Mail eingeben';
                  }
                  return null;
                },
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Interessen'),
                onSaved: (value) => interests = value ?? '',
              ),
              TextFormField(
                decoration: InputDecoration(labelText: 'Startkapital (in Euro)'),
                keyboardType: TextInputType.numberWithOptions(decimal: true),
                onSaved: (value) => capital = double.tryParse(value ?? '0.0') ?? 0.0,
              ),
              SizedBox(height: 20),
              ElevatedButton(
                child: Text('Weiter'),
                onPressed: () async {
                  if (_formKey.currentState?.validate() ?? false) {
                    _formKey.currentState?.save();

                    // Firestore-Daten speichern
                    await FirebaseFirestore.instance.collection('users').add({
                      'name': name,
                      'email': email,
                      'interests': interests,
                      'age': age,
                      'capital': capital,
                      'timestamp': FieldValue.serverTimestamp(),
                    });

                    print('Daten gespeichert: $name, $email, $interests, $age, $capital');
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}