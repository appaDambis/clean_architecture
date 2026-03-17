import 'package:clean_architecture/fetaures/intrvw_prep/user_screen.dart';
import 'package:clean_architecture/fetaures/restaurants/Data/datasources/items_datasource.dart';
import 'package:clean_architecture/fetaures/restaurants/Data/datasources/restaurant_datasource.dart';
import 'package:clean_architecture/fetaures/restaurants/Data/repositories/items_repoimpl.dart';
import 'package:clean_architecture/fetaures/restaurants/Data/repositories/restaurant_repo_impl.dart';
import 'package:clean_architecture/fetaures/restaurants/Domain/usecases/items_usecase.dart';
import 'package:clean_architecture/fetaures/restaurants/Domain/usecases/restaurant_usecase.dart';
import 'package:clean_architecture/fetaures/restaurants/Presentation/provider/items_provider.dart';
import 'package:clean_architecture/fetaures/restaurants/Presentation/provider/restaurant_provider.dart';
import 'package:clean_architecture/fetaures/user_crud/Data/user_datasource.dart';
import 'package:clean_architecture/fetaures/user_crud/Data/user_repoimpl.dart';
import 'package:clean_architecture/fetaures/user_crud/Domain/user_usecase.dart';
import 'package:clean_architecture/fetaures/user_crud/Presentation/Provider/user_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) {
              final datasource = ItemsDatasource();
              final repository = ItemsRepoimpl(datasource);
              final useCase = ItemsUsecase(repository);
              return ItemsProvider(useCase);
            },
          ),
          ChangeNotifierProvider(
            create: (_) {
              final dataSource = RestaurantDataSource();
              final repository = RestaurantRepoImpl(dataSource);
              final useCase = GetRestaurantsUseCase(repository);
              return RestaurantProvider(useCase);
            },
          ),
          ChangeNotifierProvider(
            create: (_) {
              final dataSource = UserDatasource();
              final repository = UserRepoimpl(userDatasource: dataSource);
              final usercase = UserUsecase(userRepository: repository);
              return UserProvider(usecase: usercase);
            },
          ),
        ],
        child: UserScreen(),
      ),
    );
  }
}
