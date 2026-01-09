import 'package:flutter/material.dart';
import 'package:flutter_crud_firebase/firebase_service.dart';

class AddNamePage extends StatefulWidget {
  const AddNamePage({super.key});

  @override
  State<AddNamePage> createState() => _AddNamePageState();
}

class _AddNamePageState extends State<AddNamePage> {
  TextEditingController nameController = TextEditingController(text: '');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Add name')),

      body: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          children: [
            Center(
              child: TextField(
                controller: nameController,
                decoration: InputDecoration(hintText: 'Enter name'),
              ),
            ),
            SizedBox(height: 20,),
            ElevatedButton(
              onPressed: () async {
                await addPeople(nameController.text).then((_) => {
                  Navigator.pop(context),
                }); 
                
              },
              child: Text('Guardar'),
            ),
          ],
        ),
      ),
    );
  }
}
