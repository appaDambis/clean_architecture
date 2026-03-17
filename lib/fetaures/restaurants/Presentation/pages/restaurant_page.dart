import 'package:clean_architecture/fetaures/restaurants/Presentation/provider/restaurant_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class RestaurantPage extends StatefulWidget {
  const RestaurantPage({super.key});

  @override
  State<RestaurantPage> createState() => _RestaurantPageState();
}

class _RestaurantPageState extends State<RestaurantPage> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<RestaurantProvider>(
        context,
        listen: false,
      ).getRestaurants(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Restaurant Page')),
      body: Consumer<RestaurantProvider>(
        builder:
            (BuildContext context, RestaurantProvider value, Widget? child) {
              if (value.restaurants.isEmpty) {
                return const Center(child: CircularProgressIndicator());
              }
              return ListView.builder(
                itemCount: value.restaurants.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    title: Text(value.restaurants[index].restaurantName),
                    subtitle: Text(value.restaurants[index].address),
                  );
                },
              );
            },
      ),
      // body: ListView.builder(
      //   itemCount: restaurants.length,
      //   itemBuilder: (context, index) {
      //     return ListTile(
      //       title: Text(restaurants[index].restaurantName),
      //       subtitle: Text(restaurants[index].address),
      //     );
      //   },
      // ),
    );
  }
}
