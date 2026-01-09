import 'package:flutter/material.dart';
import 'package:flutter_crud_firebase/firebase_service.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: FutureBuilder(
        future: getPeople(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          return ListView.builder(
            itemCount: snapshot.data?.length,
            itemBuilder: (context, index) {
              return Dismissible(
                onDismissed: (direction) async {
                  await deletePeople(snapshot.data![index]['uid']);
                  snapshot.data?.removeAt(index);
                },
                confirmDismiss: (direction) async {
                  bool result = false;

                  result = await showDialog(
                    context: context,
                    builder: (context) {
                      return AlertDialog(
                        title: Text(
                          '¿Estas seguro de Eliminar registro de ${snapshot.data![index]['name']}?',
                        ),
                        actions: [
                          TextButton(
                            onPressed: () {
                              return Navigator.pop(context, false);
                            },
                            child: Text('Cancelar'),
                          ),

                          TextButton(
                            onPressed: () {
                              return Navigator.pop(context, true);
                            },
                            child: Text(
                              'Eliminar',
                              style: TextStyle(color: Colors.redAccent),
                            ),
                          ),
                        ],
                      );
                    },
                  );
                  return result;
                },

                background: Container(
                  color: Colors.redAccent,
                  child: Icon(Icons.delete),
                ),
                direction: DismissDirection.endToStart,
                key: Key(snapshot.data![index]['uid']),
                child: ListTile(
                  title: Text(snapshot.data![index]['name']),

                  onTap: (() async {
                    await Navigator.pushNamed(
                      context,
                      '/edit',
                      arguments: {
                        'name': snapshot.data![index]['name'],
                        'uid': snapshot.data![index]['uid'],
                      },
                    );
                    setState(() {});
                  }),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.pushNamed(context, '/add');
          setState(() {});
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
