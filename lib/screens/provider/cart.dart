import 'package:flutter/material.dart';
import 'package:flutter_application_1/screens/provider/product.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopCubit, int>(
      builder: (context, state) {
        final cubit = context.watch<ShopCubit>();
        return Scaffold(
          appBar: AppBar(title: Text("Cart")),
          body: cubit.cart.isEmpty
              ? Center(child: Text("Cart is Empty"))
              : Column(
                  children: [
                    Expanded(
                      child: ListView.builder(
                        itemCount: cubit.cart.length,
                        itemBuilder: (context, index) {
                          final item = cubit.cart[index];
                          return ListTile(
                            title: Text(item.name),
                            subtitle: Text("\$${item.price}"),
                          );
                        },
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(15.0),
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<ShopCubit>().placeOrder();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text("Order placed successfully"),
                            ),
                          );
                        },
                        child: Text("Place Order"),
                      ),
                    ),
                  ],
                ),
        );
      },
    );
  }
}
