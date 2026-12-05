import 'package:dio/dio.dart';
import 'package:todolist_final/models/todolist_model.dart';

class TodolistService {
  static Dio dio = Dio();
  static Future<TodolistModel> GetList() async{
    try{
      Response response=await dio.get("https://mytodoapi.runasp.net/api/TodoItems/");
      return TodolistModel.fromJson(response.data);
    }on DioException catch(dioError){
      throw Exception(dioError.message);
    }catch(anotherError){
      throw Exception(anotherError.toString());
    }
  }
  static Future<void> CraeteItem({required String title}) async{
    try{
      await dio.post("https://mytodoapi.runasp.net/api/TodoItems/",data: {
        "Title":title
      });
    }on DioException catch(dioError){
      throw Exception(dioError.message);
    }catch(anotherError){
      throw Exception(anotherError.toString());
    }
  }
  static Future<void> UpdateItem({required int id,required String title}) async{
    try{
      await dio.put("https://mytodoapi.runasp.net/api/TodoItems/$id",data: {
        "Title":title
      });
    }on DioException catch(dioError){
      throw Exception(dioError.message);
    }catch(anotherError){
      throw Exception(anotherError.toString());
    }
  }
  static Future<void> DeleteItem({required int id}) async{
    try{
      await dio.delete("https://mytodoapi.runasp.net/api/TodoItems/$id");
    }on DioException catch(dioError){
      throw Exception(dioError.message);
    }catch(anotherError){
      throw Exception(anotherError.toString());
    }
  }
}