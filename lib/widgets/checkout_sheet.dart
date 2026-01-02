import 'package:expense_app/screens/order_confirmation.dart';
import 'package:flutter/material.dart';

class CheckoutSheet extends StatefulWidget {
  final double totalPrice;
  const CheckoutSheet({super.key, required this.totalPrice});

  @override
  State<CheckoutSheet> createState() => _CheckoutSheetState();
}

class _CheckoutSheetState extends State<CheckoutSheet> {
  String selectedDelivery = "Home Delivery";
  String selectedPayment = "Credit Card";
  String promoCode = "";
  double discount = 0;

  double get finalPrice => widget.totalPrice - discount;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        const Center(
          child: SizedBox(
            height: 4,
            width: 50,
            child: DecoratedBox(
              decoration: BoxDecoration(
                  color: Colors.grey,
                  borderRadius: BorderRadius.all(Radius.circular(2))),
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text("Delivery Options",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        RadioListTile<String>(
          title: const Text("Home Delivery"),
          value: "Home Delivery",
          groupValue: selectedDelivery,
          onChanged: (val) => setState(() => selectedDelivery = val!),
        ),
        RadioListTile<String>(
          title: const Text("Pick Up"),
          value: "Pick Up",
          groupValue: selectedDelivery,
          onChanged: (val) => setState(() => selectedDelivery = val!),
        ),
        const SizedBox(height: 16),
        const Text("Payment Method",
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        RadioListTile<String>(
          title: const Text("Credit Card"),
          value: "Credit Card",
          groupValue: selectedPayment,
          onChanged: (val) => setState(() => selectedPayment = val!),
        ),
        RadioListTile<String>(
          title: const Text("Cash on Delivery"),
          value: "Cash on Delivery",
          groupValue: selectedPayment,
          onChanged: (val) => setState(() => selectedPayment = val!),
        ),
        const SizedBox(height: 16),
        TextField(
          decoration: InputDecoration(
            labelText: "Promo Code",
            suffixIcon: TextButton(
              onPressed: () {
                setState(() {
                  if (promoCode.toUpperCase() == "SAVE10") {
                    discount = widget.totalPrice * 0.1;
                  } else {
                    discount = 0;
                  }
                });
              },
              child: const Text("Apply"),
            ),
            border:
                OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
          ),
          onChanged: (val) => promoCode = val,
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Total Cost",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text("\$${finalPrice.toStringAsFixed(2)}",
                style:
                    const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        const SizedBox(height: 24),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.green,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
           onPressed: () {
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const OrderConfirmationScreen()),
  );
},

            child: const Text("Place Order",
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold)),
          ),
        ),
      ],
    );
  }
}
