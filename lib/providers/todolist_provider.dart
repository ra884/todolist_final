import 'package:flutter/material.dart';
import 'package:todolist_final/models/todolist_model.dart';
import 'package:todolist_final/services/todolist_service.dart';

class TodolistProvider extends ChangeNotifier{
  TodolistModel? todoObject;
  Future<void> RequestGetList() async{
    todoObject=await TodolistService.GetList();
    notifyListeners();
  }
  Future<void> RequestCreateItem({required String title}) async{
    await TodolistService.CraeteItem(title: title);
    RequestGetList();
  }
  Future<void> RequestUpdateItem({required int id ,required String title}) async{
    await TodolistService.UpdateItem(id: id, title: title);
    RequestGetList();
  }
  Future<void> RequestDeleteItem({required int id}) async{
    await TodolistService.DeleteItem(id: id);
    RequestGetList();
  }
}