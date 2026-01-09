import 'package:flutter/material.dart';
import 'package:flutter_crud_firebase/firebase_service.dart';

class EditNamePage extends StatefulWidget {
  const EditNamePage({super.key});

  @override
  State<EditNamePage> createState() => _EditNamePageState();
}

class _EditNamePageState extends State<EditNamePage> {
  TextEditingController nameController = TextEditingController(text: '');

  @override
  Widget build(BuildContext context) {
    final Map arguments = ModalRoute.of(context)!.settings.arguments as Map;

    nameController.text = arguments['name'];

    return Scaffold(
      appBar: AppBar(title: Text('Edit name')),

      body: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Column(
          children: [
            Center(
              child: TextField(
                controller: nameController,
                decoration: InputDecoration(hintText: 'Enter New Name'),
              ),
            ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await updatePeople(
                  arguments['uid'],
                  nameController.text,
                ).then((value) => Navigator. pop(context));
              },
              child: Text('Actualizar'),
            ),
          ],
        ),
      ),
    );
  }
}
