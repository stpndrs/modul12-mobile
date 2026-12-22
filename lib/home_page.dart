import 'package:flutter/material.dart';
import 'package:mod12_103082430002/http_controller.dart';
import 'package:mod12_103082430002/user_model.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<UserModel> _listUser = [];
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  void _refreshData() async {
    final data = await HttpController.getUsers();
    setState(() {
      _listUser = data;
    });
  }

  @override
  void initState() {
    super.initState();
    _refreshData();
  }

  void _deleteUser(String id)  async {
    await HttpController.deleteUser(id);
    _refreshData();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView.builder(
          itemCount: _listUser.length,
          itemBuilder: (context, index) {
            if (_listUser.isEmpty) {
              return Center(child: Text('Data kosong'));
            }
            UserModel userModel = _listUser[index];
            return ListTile(
              title: Text(userModel.title ?? ""),
              subtitle: Text(userModel.description ?? ""),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                      onPressed: () {
                        _openFormModal(data: userModel);
                      },
                      icon: Icon(Icons.edit)
                  ),
                  IconButton(
                      onPressed: () {
                        _openDeleteDialog(userModel.id);
                      },
                      icon: Icon(Icons.delete)
                  ),
                ],
              )
            );
        },
      ),
      floatingActionButton: FloatingActionButton(onPressed: _openFormModal, child: Icon(Icons.add)),
    );
  }

  void _openFormModal({UserModel? data}) {
    if (data != null) {
      _titleController.text = data.title ?? "";
      _descriptionController.text = data.description ?? "";
    } else {
      _titleController.clear();
      _descriptionController.clear();
    }

    showModalBottomSheet(context: context, builder: (_) => Padding(padding: EdgeInsets.all(16), child: Column(children: [
      TextField(
        controller: _titleController,
        decoration: const InputDecoration(labelText: "Title"),
      ),
      SizedBox(height: 12,),
      TextField(
        controller: _descriptionController,
        decoration: const InputDecoration(labelText: "Description"),
      ),
      SizedBox(height: 12,),
      ElevatedButton(onPressed: () async {
        if (data != null) {
          data.description = _descriptionController.text;
          data.title = _titleController.text;
          await HttpController.updateUser(data);
        } else {
          await HttpController.createUser(
            title: _titleController.text,
            description: _descriptionController.text
          );
        }

        Navigator.of(context).pop();
        _refreshData();
      },
      child: Text("Simpan"))
    ])));
  }

  void _openDeleteDialog(String? id) {
    showDialog(context: context, builder: (context) {
      return AlertDialog(
        title: Text("Hapus data"),
        actions: [
          TextButton( 
            onPressed: () => {
              Navigator.of(context).pop()
            },
            child: Text("Batal"),
          ),
          TextButton(
            onPressed: () => {
              if (id != null) {
                _deleteUser(id)
              }
            },
          child: Text("Hapus"),
          )
        ],
      );
    });
  }
}
