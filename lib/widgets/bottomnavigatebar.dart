import 'package:flutter/material.dart';

class BottomNav extends StatelessWidget {
  final int index;
  final Function(int) onTap;

  const BottomNav({super.key, required this.index, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      margin: const EdgeInsets.all(12),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          item("assets/icons/shop.png", "Shop", 0),
          item("assets/icons/explore.png", "Explore", 1),
          item("assets/icons/cart.png", "Cart", 2),
          item("assets/icons/fav.png", "Favourite", 3),
          item("assets/icons/account.png", "Account", 4),
        ],
      ),
    );
  }

  Widget item(String icon, String text, int i) {
    bool active = index == i;

    return GestureDetector(
      onTap: () => onTap(i),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset(
            icon,
            height: 24,
            color: active ? Colors.green : Colors.black54,
          ),
          Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: active ? Colors.green : Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}
