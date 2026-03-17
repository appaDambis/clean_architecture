import 'package:clean_architecture/fetaures/user_crud/Data/user_datasource.dart';
import 'package:clean_architecture/fetaures/user_crud/Domain/user_entities.dart';
import 'package:clean_architecture/fetaures/user_crud/Domain/user_repository.dart';

class UserRepoimpl implements UserRepository {
  final UserDatasource userDatasource;
  UserRepoimpl({required this.userDatasource});

  Future<List<UserEntities>> getUsers() {
    try {
      final result = userDatasource.getUser();
      return result;
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  @override
  Future<List<UserEntities>> addUser() {
    // TODO: implement addUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserEntities>> deleteUser() {
    // TODO: implement deleteUser
    throw UnimplementedError();
  }

  @override
  Future<List<UserEntities>> updateUser() {
    // TODO: implement updateUser
    throw UnimplementedError();
  }
}
