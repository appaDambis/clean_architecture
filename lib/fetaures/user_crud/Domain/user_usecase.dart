import 'package:clean_architecture/fetaures/user_crud/Domain/user_entities.dart';
import 'package:clean_architecture/fetaures/user_crud/Domain/user_repository.dart';

class UserUsecase {
  final UserRepository userRepository;
  UserUsecase({required this.userRepository});

  Future<List<UserEntities>> getUsers() async {
    return await userRepository.getUsers();
  }

  Future<List<UserEntities>> addUser() async {
    return await userRepository.addUser();
  }

  Future<List<UserEntities>> updateUser() async {
    return await userRepository.updateUser();
  }

  Future<List<UserEntities>> deleteUser() async {
    return await userRepository.deleteUser();
  }
}
