import 'package:clean_architecture/fetaures/user_crud/Presentation/Provider/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    Future.microtask(
      () => Provider.of<UserProvider>(listen: false, context).getUsers(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Users screemn")),
      body: Consumer<UserProvider>(
        builder: (ctx, value, child) {
          if (value.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }
          if (value.error.isNotEmpty) {
            return Center(child: Text('Error: ${value.error}'));
          }
          if (value.list.isEmpty) {
            return const Center(child: Text("No Users Found"));
          }
          return ListView.builder(
            itemCount: value.list.length,
            itemBuilder: (ctx, index) {
              final item = value.list[index];
              return ListTile(
                title: Text(item.title),
                subtitle: Text(item.body),
              );
            },
          );
        },
      ),
    );
  }
}
