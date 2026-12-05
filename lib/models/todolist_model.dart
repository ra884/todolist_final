class TodolistModel {
  final String message;
  final bool status;
  final List<TodolistItemModel> todoList;

  new({required this.message, required this.status, required this.todoList});
  factory TodolistModel.fromJson(Map<String, dynamic> json) {
    final tempList = json["todoList"]
        .map<TodolistItemModel>(
          (item) => TodolistItemModel(
            id: item["id"],
            title: item["title"] ?? "",
            description: item["description"] ?? "",
            isCompleted: item["isCompleted"] ?? "",
            createdAt: item["createdAt"] ?? "",
          ),
        )
        .toList();
    return TodolistModel(
      message: json["message"],
      status: json["status"],
      todoList: tempList,
    );
  }
}

class TodolistItemModel {
  final int id;
  final String title;
  final String description;
  final bool isCompleted;
  final String createdAt;

  new({
    required this.id,
    required this.title,
    required this.description,
    required this.isCompleted,
    required this.createdAt,
  });
}
