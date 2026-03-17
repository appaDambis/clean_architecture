import 'package:clean_architecture/fetaures/user_crud/Domain/user_entities.dart';

class UserModel extends UserEntities {
  UserModel({
    required super.userId,
    required super.id,
    required super.body,
    required super.title,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      userId: json['userId'],
      id: json['id'],
      body: json['body'],
      title: json['title'],
    );
  }

  Map<String, dynamic> toJson() {
    return {'userId': userId, 'id': id, 'body': body, 'title': title};
  }
}
