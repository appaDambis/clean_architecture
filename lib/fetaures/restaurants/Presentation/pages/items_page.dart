import 'package:clean_architecture/fetaures/restaurants/Presentation/pages/item_detail_page.dart';
import 'package:clean_architecture/fetaures/restaurants/Presentation/provider/items_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class ItemsPage extends StatefulWidget {
  const ItemsPage({super.key});

  @override
  State<ItemsPage> createState() => _ItemsPageState();
}

class _ItemsPageState extends State<ItemsPage> {
  @override
  void initState() {
    super.initState();
    // TODO: implement initState
    Future.microtask(
      () => Provider.of<ItemsProvider>(context, listen: false).get_items(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Items Page")),
      body: Consumer<ItemsProvider>(
        builder: (BuildContext ctx, ItemsProvider value, Widget? child) {
          if (value.items.isEmpty) {
            return CircularProgressIndicator();
          } else {
            return ListView.builder(
              itemCount: value.items.length,

              itemBuilder: (ctx, index) {
                final item = value.items[index];
                return ListTile(
                  title: Text(item.itemName),
                  subtitle: Text("\$${item.itemPrice}"),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ItemDetailPage(item: item),
                      ),
                    );
                  },
                );
              },
            );
          }
        },
      ),
    );
  }
}
