import 'package:clean_architecture/fetaures/user_crud/Domain/user_entities.dart';

abstract class UserRepository {
  Future<List<UserEntities>> getUsers();
  Future<List<UserEntities>> addUser();
  Future<List<UserEntities>> updateUser();
  Future<List<UserEntities>> deleteUser();
}
