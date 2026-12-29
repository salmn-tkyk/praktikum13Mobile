import 'package:flutter/material.dart';
import 'package:kudaliar/firestore_service.dart';
import 'package:kudaliar/http_controller.dart';
import 'package:kudaliar/user_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState ();
}

class _HomePageState extends State<HomePage> {

  
  final FirestoreService firestoreService = FirestoreService();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  // void _refreshData()async{
  //   final data = await HttpController.getUser();
  //   setState((){
  //     // listUser = data;
  //   });
  // }


  void _delete(String id) async{
    await firestoreService.deleteUser(id);
    // await HttpController.deleteUser(id);
    // _refreshData();
  }

  @override
  void initState() {
    super.initState();
    // _refreshData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder(
        stream: FirestoreService().getUsers(),
        builder: (context, asyncSnapshot) {

          //optional
          if(asyncSnapshot.connectionState == ConnectionState.waiting){
            return Center(child: CircularProgressIndicator());
          }
          if(asyncSnapshot.hasError){
            return Center(child: Text("Terjadi kesalahan"));
          }
          //optional
          final docs = asyncSnapshot.data?.docs ?? [];
          //docs ()data mentah => list<QuareyDocumentSnapshot> => List<Map<String, dynamic>>
          //cara 1
          List<Map<String,dynamic>> listData = docs.map(
            ((e) => e.data() as Map<String,dynamic>)
          ).toList();

          //cara 2
          List<UserModel> listUser= docs.map(
            (e)=> UserModel.fromJson(
              (e.data() as Map<String,dynamic>))..id = e.id
          ).toList();

          return ListView.builder(
            itemCount: listUser.length,
            itemBuilder: (context, index){
            //optional
            if(listUser.isEmpty){
              return Center(child: Text("tidak ada data"));
            }


              if(listUser.isEmpty){
                return Center(child: Text("tidak ada data"));
              }
          
              UserModel userModel = listUser[index];
              return ListTile(
                title : Text(userModel.title?? ""),
                subtitle: Text(userModel.description??""),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children:[
                    IconButton(onPressed: (){
                      _openFormModal(data: userModel);
                    }, icon: Icon(Icons.edit)),
                    IconButton(onPressed: (){
                      _openDeleteDialog(id: userModel.id??"");
                    }, icon: Icon(Icons.delete)),
                  ]
                ),
              );
            } 
          );
        }
      ),
      floatingActionButton:FloatingActionButton(
        onPressed: _openFormModal,
        child: Icon(Icons.delete),

      )
    );
  }
 void _openFormModal({UserModel? data}) {
    if (data != null) {
      _titleController.text = data.title ?? "";
    } else {
      _titleController.clear();
      _descriptionController.clear();
    }

     showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: _descriptionController,
              decoration: const InputDecoration(labelText: "description"),
            ),
            SizedBox(height: 12),

            ElevatedButton(
              onPressed: () async {
                if (data != null) {
                  // update mas
                  data.description = _descriptionController.text;
                  data.title = _titleController.text;
                  await firestoreService.updateUser(data);
                } else {
                  // Create mas
                  await firestoreService.createUser(
                    title: _titleController.text,
                    description: _descriptionController.text,
                  );
                }
                Navigator.of(context).pop();
                // _refreshData();
              },
              child: Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }

   void _openDeleteDialog({String? id}) {
    showDialog(
      context: context,
      builder: (context){
        return AlertDialog(
          title : Text("Hapus Data"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of( context).pop();
              },
              child:Text("Batal"),

            ),
            TextButton(
              onPressed:(){
                if(id !=null){
                  _delete(id);
                }
              },
              child: Text("Hapus"),
            )

          ]
        );
      }
    );
   }
}