import 'package:flutter/material.dart';
import '../models/menu_item.dart';
import '../widgets/menu_card.dart';

class OrderDashboard extends StatefulWidget {
  const OrderDashboard({super.key});

  @override
  State<OrderDashboard> createState() => _OrderDashboardState();
}

class _OrderDashboardState extends State<OrderDashboard> {
  final Map<int, int> _qty = {};
  late TextEditingController _searchController;
  String _searchQuery = "";

  // Derived State calculations
  double get _totalPrice {
    var sum = 0.0;
    _qty.forEach((i, q) => sum += campusMenu[i].price * q);
    return sum;
  }

  int get _totalItemsCount {
    var count = 0;
    _qty.forEach((_, q) => count += q);
    return count;
  }

  @override
  void initState() {
    super.initState();
    debugPrint('OrderDashboard: initState() — executed');
    _searchController = TextEditingController();
    _searchController.addListener(() {
      setState(() {
        _searchQuery = _searchController.text.toLowerCase();
      });
    });
  }

  @override
  void dispose() {
    debugPrint('OrderDashboard: dispose() — cleaning resources');
    _searchController.dispose();
    super.dispose();
  }

  void _changeQuantity(int index, int delta) {
    setState(() {
      final next = (_qty[index] ?? 0) + delta;
      if (next <= 0) {
        _qty.remove(index);
      } else {
        _qty[index] = next;
      }
    });
  }

  Future<void> _clearOrder() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Reset Order?'),
        content: const Text('This action clears all item calculations currently on screen.'),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () => Navigator.pop(ctx, true),
              child: const Text('Clear Everything')),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      setState(() => _qty.clear());
      
      // Challenge 2: Present SnackBar validation feedback safely
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Order cleared'),
          duration: Duration(seconds: 2),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    debugPrint('OrderDashboard: build() — painting UI view hierarchy');

    // Challenge 3: Perform localized item matching/filtering optimization
    final filteredIndices = <int>[];
    for (int i = 0; i < campusMenu.length; i++) {
      if (campusMenu[i].name.toLowerCase().contains(_searchQuery)) {
        filteredIndices.add(i);
      }
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('GCTU Counter Hub'),
        actions: [
          // Challenge 1: Integrated native badge component mapping total item counts
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Badge(
              label: Text('$_totalItemsCount'),
              isLabelVisible: _totalItemsCount > 0,
              child: const Icon(Icons.shopping_cart),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.refresh_sharp),
            onPressed: _qty.isEmpty ? null : _clearOrder,
          ),
        ],
      ),
      body: Column(
        children: [
          // Challenge 3: Elegant, clean entry search box wrapper
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search delicious meals...',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                filled: true,
                fillColor: Colors.grey[100],
              ),
            ),
          ),
          Expanded(
            child: filteredIndices.isEmpty
                ? const Center(child: Text('No menu items match your query.'))
                : ListView.builder(
                    itemCount: filteredIndices.length,
                    itemBuilder: (context, index) {
                      final originalIndex = filteredIndices[index];
                      final item = campusMenu[originalIndex];
                      final q = _qty[originalIndex] ?? 0;
                      return MenuCard(
                        item: item,
                        quantity: q,
                        onDecrement: () => _changeQuantity(originalIndex, -1),
                        onIncrement: () => _changeQuantity(originalIndex, 1),
                      );
                    },
                  ),
          ),
        ],
      ),
      bottomNavigationBar: BottomAppBar(
        height: 80,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text('Basket Total', style: TextStyle(color: Colors.grey)),
                Text(
                  'GHS ${_totalPrice.toStringAsFixed(2)}',
                  style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF002060)),
                ),
              ],
            ),
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF002060),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: _qty.isEmpty ? null : () {}, 
              label: const Text('Pay Out'),
              icon: const Icon(Icons.arrow_forward),
            )
          ],
        ),
      ),
    );
  }
}