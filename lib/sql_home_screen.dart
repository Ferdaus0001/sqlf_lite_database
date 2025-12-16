
import 'package:flutter/material.dart';
import 'package:sql_learing/db_hender.dart';
import 'package:sql_learing/notes.dart';

class SqlHomeScreen extends StatefulWidget {
  const SqlHomeScreen({super.key});

  @override
  State<SqlHomeScreen> createState() => _SqlHomeScreenState();
}

class _SqlHomeScreenState extends State<SqlHomeScreen> {
  DBHelper? dbHelper;
  late Future<List<NotesModel>> notesList;
  @override
  void initState() {
    // TODO: implement initState
    dbHelper = DBHelper();
    super.initState();
    notesList = dbHelper!.getNoteList(); // ⭐ MUST
  }
  
  loadData()async{
    notesList = dbHelper!.getNoteList();
  }

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Padding(padding: EdgeInsets.symmetric(horizontal: 11,vertical: 11),
        child: Expanded(
          child: FutureBuilder<List<NotesModel>>(
            future: notesList,
            builder: (context, snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              if (snapshot.hasError) {
                return Center(child: Text(snapshot.error.toString()));
              }

              if (!snapshot.hasData || snapshot.data!.isEmpty) {
                return const Center(child: Text('No notes found'));
              }

              return Card(
                child: ListView.builder(
                  reverse: true,
                  shrinkWrap: true,
                  itemCount: snapshot.data!.length,
                  itemBuilder: (context, index) {
                    return Dismissible(
                      key: ValueKey(snapshot.data![index].id),
                      background: Container(color: Colors.red),
                      onDismissed: (direction) async {
                        await dbHelper!.delete(snapshot.data![index].id!);

                        setState(() {
                          notesList = dbHelper!.getNoteList();
                        });
                      },
                      child: ListTile(
                        title: Text(snapshot.data![index].title ?? ''),
                        subtitle: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(snapshot.data![index].email ?? ''),
                            Text(snapshot.data![index].descrpation ?? ''),
                            Text(snapshot.data![index].age.toString()),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
      ),
        floatingActionButton: FloatingActionButton(
          onPressed: () async {
            debugPrint('tap');

            await dbHelper?.insert(
              NotesModel(
                title: 'Sql',
                age: 22,
                descrpation: 'this is my fast sql',
                email: 'ferdaushossan777@gamil.com',
              ),
            );

            debugPrint('data added');

            // 🔥 UI refresh here
            setState(() {
              notesList = dbHelper!.getNoteList();
            });
          },
          child: const Icon(Icons.add),
        ),
    );

  }

}
