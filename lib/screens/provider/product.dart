import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/provider/cart.dart';
import 'package:flutter_application_1/screens/provider/favorite.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Product {
  final String name;
  final double price;
  bool isFavorite;
  Product({required this.name, required this.price, this.isFavorite = false});
}

class ShopCubit extends Cubit<int> {
  ShopCubit() : super(0);
  final List<Product> products = [
    Product(name: "Wireless Headphones", price: 99.99),
    Product(name: "Smart Watch", price: 199.99),
    Product(name: "Portable Charger", price: 39.99),
    Product(name: "Bluetooth Speaker", price: 79.99),
    Product(name: "Fitness Tracker", price: 59.99),
  ];
  final List<Product> cart = [];
  final List<Product> favorites = [];
  void addToCart(Product product) {
    if (!cart.contains(product)) {
      cart.add(product);
      emit(state + 1);
    }
  }

  void toggleFavorite(Product product) {
    product.isFavorite = !product.isFavorite;
    if (product.isFavorite) {
      favorites.add(product);
    } else {
      favorites.remove(product);
    }
    emit(state + 1);
  }

  void removeFromFavorite(Product product) {
    product.isFavorite = false;
    favorites.remove(product);
    emit(state + 1);
  }

  void placeOrder() {
    cart.clear();
    emit(state + 1);
  }
}

class ProductScreen extends StatelessWidget {
  const ProductScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopCubit, int>(
      builder: (context, state) {
        final cubit = context.watch<ShopCubit>();
        return Scaffold(
          appBar: AppBar(
            title: Text("Catalog"),
            actions: [
              Stack(
                children: [
                  IconButton(
                    icon: Icon(Icons.shopping_cart),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => CartScreen()),
                      );
                    },
                  ),
                  if (cubit.cart.isNotEmpty)
                    Positioned(
                      right: 4,
                      top: 4,
                      child: CircleAvatar(
                        radius: 8,
                        backgroundColor: Colors.red,
                        child: Text(
                          cubit.cart.length.toString(),
                          style: TextStyle(fontSize: 10, color: Colors.white),
                        ),
                      ),
                    ),
                ],
              ),
              IconButton(
                icon: Icon(Icons.favorite),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => FavoriteScreen()),
                  );
                },
              ),
            ],
          ),
          body: ListView.builder(
            itemCount: cubit.products.length,
            itemBuilder: (context, index) {
              final product = cubit.products[index];
              return Container(
                margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Icon(Icons.shopping_bag),
                    const SizedBox(width: 15),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            product.name,
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text("\$${product.price}"),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: Icon(
                        product.isFavorite
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: product.isFavorite ? Colors.red : Colors.grey,
                      ),
                      onPressed: () {
                        context.read<ShopCubit>().toggleFavorite(product);
                      },
                    ),
                    IconButton(
                      icon: Icon(Icons.add_shopping_cart),
                      onPressed: () {
                        context.read<ShopCubit>().addToCart(product);
                      },
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
