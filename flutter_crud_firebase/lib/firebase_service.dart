import 'package:cloud_firestore/cloud_firestore.dart';

// iniciamos la base de datos 
FirebaseFirestore db = FirebaseFirestore.instance;

//obtenemos la lista de personas 
Future<List> getPeople() async {
  List people = [];
  CollectionReference collectionReferencePeople = db.collection('people');
  QuerySnapshot queryPeople = await collectionReferencePeople.get();
  queryPeople.docs.forEach((documento) {
    final Map<String, dynamic> data = documento.data() as Map<String, dynamic>;
    final person = {'name': data['name'], 'uid': documento.id};
    people.add(person);
  });
  return people;
}

// Guardar en base de datos
Future<void> addPeople(String name) async {
  await db.collection('people').add({'name': name});
}

//Actualizar un registro

Future<void> updatePeople(String uid, String newName) async {
  await db.collection('people').doc(uid).update({'name': newName});
}

// Borrar Datos de la DB

Future<void> deletePeople(String uid) async {
  await db.collection('people').doc(uid).delete();
}
