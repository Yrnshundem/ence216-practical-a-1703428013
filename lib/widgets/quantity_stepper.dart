import 'package:flutter/material.dart';

class QuantityStepper extends StatelessWidget {
  final int quantity;
  final VoidCallback onDecrement;
  final VoidCallback onIncrement;

  // Challenge 4 Explanation: This widget can be stateless because it does not manage or
  // persist its own state. It simply renders the data given to it via 'quantity'
  // and communicates interactions back up to the parent via callbacks.
  const QuantityStepper({
    super.key,
    required this.quantity,
    required this.onDecrement,
    required this.onIncrement,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        IconButton(
          icon: Icon(
            quantity == 0 ? Icons.remove_circle_outline : Icons.remove_circle,
            color: quantity == 0 ? Colors.grey : Colors.redAccent,
          ),
          onPressed: quantity == 0 ? null : onDecrement,
        ),
        Container(
          alignment: Alignment.center,
          width: 32,
          child: Text(
            '$quantity',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: quantity > 0 ? const Color(0xFF002060) : Colors.black54,
            ),
          ),
        ),
        IconButton(
          icon: const Icon(Icons.add_circle, color: Color(0xFF002060)),
          onPressed: onIncrement,
        ),
      ],
    );
  }
}
