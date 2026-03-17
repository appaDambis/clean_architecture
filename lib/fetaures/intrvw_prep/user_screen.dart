import 'package:clean_architecture/fetaures/intrvw_prep/UserApiService..dart';
import 'package:clean_architecture/fetaures/intrvw_prep/users_model.dart';
import 'package:flutter/material.dart';

class UserScreen extends StatelessWidget {
  final Userapiservice userapiservice = Userapiservice();
  UserScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Users")),
      body: Center(
        child: Column(
          children: [
            FutureBuilder(
              future: userapiservice.fetchUser(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Center(child: Text("No userss"));
                } else if (snapshot.hasData) {
                  final user = snapshot.data!;
                  return Column(
                    children: [
                      Text("User id: ${user.id}"),
                      Text("User name: ${user.name}"),
                      Text("Email: ${user.email}"),
                    ],
                  );
                }
                return SizedBox();
              },
            ),
            TextButton(
              onPressed: () async {
                final user = UserModel(name: "Tushar", email: "Appa@baily");
                await userapiservice.createUser(user);
              },
              child: Text("Add user"),
            ),
          ],
        ),
      ),
    );
  }
}
