import 'package:expense_app/screens/favourite_data.dart';
import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../utils/colors.dart';

class FavouriteScreen extends StatefulWidget {
  const FavouriteScreen({super.key});

  @override
  State<FavouriteScreen> createState() => _FavouriteScreenState();
}

class _FavouriteScreenState extends State<FavouriteScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        centerTitle: true,
        title: const Text(
          "Favourites",
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context); // go back to previous screen
          },
        ),
      ),
      body: favouriteProducts.isEmpty
          ? const Center(
              child: Text(
                "No favourite items yet",
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.only(bottom: 70), // leave space for button
              itemCount: favouriteProducts.length,
              itemBuilder: (context, index) {
                final product = favouriteProducts[index];
                return ListTile(
                  leading: Image.asset(
                    product.image,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                  title: Text(product.name),
                  subtitle: Text(product.quantity),
                  trailing: Text("Rs ${product.price}"),
                  onTap: () {
                    // optional: navigate to product details
                  },
                );
              },
            ),

      // ---------------- Add to Cart Button Fixed at Bottom ----------------
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SizedBox(
          height: 50,
          child: ElevatedButton(
            onPressed: () {
              // Add to cart logic for favourite products
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.splash,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              "Add to Cart",
              style: TextStyle(fontSize: 18,color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}



