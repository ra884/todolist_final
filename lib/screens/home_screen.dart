import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:todolist_final/providers/todolist_provider.dart';
import 'package:todolist_final/widgets/custom_listtile.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  TextEditingController titleController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var provider = context.read<TodolistProvider>();
    return Scaffold(
      body: Consumer<TodolistProvider>(
        builder: (context, value, child) {
          var data = value.todoObject?.todoList;
          if (data == null) {
            value.RequestGetList();
            return Center(child: CircularProgressIndicator());
          } else {
            return Container(
              color: const Color.fromARGB(255, 234, 154, 181),
              child: Column(
                children: [
                  Row(
                    children: [
                      Icon(Icons.menu),
                      Text(
                        "ToDayDo",
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: .bold,
                        ),
                      ),
                    ],
                  ),
                  Text("${data.length} Tasks"),
                  Padding(
                    padding: const EdgeInsets.all(30),
                    child: Container(
                      width: double.infinity,
                      height: 600,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: const Color.fromARGB(255, 238, 223, 228),
                      ),
                      child: Expanded(
                        child: ListView.builder(
                          itemCount: data.length,
                          itemBuilder: (context, index) {
                            return CustomListtile(todoItem: data[index]);
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
      floatingActionButtonLocation: .centerFloat,
      floatingActionButton: FloatingActionButton(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(50)),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisAlignment: .center,
                  children: [
                    Text("Add Task"),
                    TextField(
                      controller: titleController,
                      decoration: InputDecoration(
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(20),
                        ),
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        provider.RequestCreateItem(title: titleController.text);
                      },
                      child: Text("Add"),
                    ),
                  ],
                ),
              );
            },
          );
        },
        child: Icon(Icons.add),
      ),
    );
  }
}
