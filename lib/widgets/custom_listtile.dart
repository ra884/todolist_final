import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist_final/models/todolist_model.dart';
import 'package:todolist_final/providers/todolist_provider.dart';

class CustomListtile extends StatelessWidget {
  final TodolistItemModel todoItem;
  TextEditingController titleController=TextEditingController();
  CustomListtile({super.key, required this.todoItem});

  @override
  Widget build(BuildContext context) {
    var provider=context.read<TodolistProvider>();
    return Card(
      elevation: 5,
      child: ListTile(
        leading: Text(todoItem.title),
        trailing: Row(mainAxisSize: .min,spacing: 5,
        children: [
          IconButton(onPressed: (){
            showModalBottomSheet(context: context, builder: (context) {
              return Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: .center,
                  children: [
                    Text("Update Task"),
                    TextField(controller: titleController,decoration: InputDecoration(border: OutlineInputBorder(borderRadius: BorderRadius.circular(20))),),
                    ElevatedButton(onPressed: (){
                      provider.RequestUpdateItem(id: todoItem.id, title: titleController.text);
                    }, child: Text("Update"))
                  ],
                ),
              );
            },);
          }, icon: Icon(Icons.edit,color: Colors.blueAccent,)),
          IconButton(onPressed: (){
            provider.RequestDeleteItem(id: todoItem.id);
          }, icon: Icon(Icons.delete,color: Colors.red,))
        ],),
      ),
    );
  }
}