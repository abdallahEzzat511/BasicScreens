import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/provider/product.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<ShopCubit>();
    return Scaffold(
      appBar: AppBar(title: Text("Favorites")),
      body: BlocBuilder<ShopCubit, void>(
        builder: (context, state) {
          if (cubit.favorites.isEmpty) {
            return Center(child: Text("No Favorites Yet"));
          }
          return ListView.builder(
            itemCount: cubit.favorites.length,
            itemBuilder: (context, index) {
              final item = cubit.favorites[index];
              return ListTile(
                title: Text(item.name),
                subtitle: Text("\$${item.price}"),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(Icons.add_shopping_cart),
                      onPressed: () {
                        cubit.addToCart(item);
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
                      onPressed: () {
                        cubit.removeFromFavorite(item);
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
