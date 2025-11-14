import 'package:flutter/material.dart';

void main() {
  runApp(const App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Sandwich Shop App',
      home: OrderScreen(),
    );
  }
}

class OrderScreen extends StatefulWidget {
  final int maxQuantity;

  const OrderScreen({super.key, this.maxQuantity = 5});

  @override
  State<OrderScreen> createState() => _OrderScreenState();
}

class _OrderScreenState extends State<OrderScreen> {
  int _quantity = 0;
  String _sandwichType = 'Footlong';
  String _note = '';
  final TextEditingController _noteController = TextEditingController();

  void _increaseQuantity() {
    if (_quantity < widget.maxQuantity) {
      setState(() => _quantity++);
    }
  }

  void _decreaseQuantity() {
    if (_quantity > 0) {
      setState(() => _quantity--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool canAdd = _quantity < widget.maxQuantity;
    final bool canRemove = _quantity > 0;

    return Scaffold(
      appBar: AppBar(title: const Text('Sandwich Counter')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0), // ✅ ADDED PADDING
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              OrderItemDisplay(_quantity, _sandwichType),
              const SizedBox(height: 20),

              SegmentedButton<String>(
                segments: const <ButtonSegment<String>>[
                  ButtonSegment(
                    value: 'Footlong',
                    label: Text('Footlong'),
                    icon: Icon(Icons.straighten),
                  ),
                  ButtonSegment(
                    value: 'Six-inch',
                    label: Text('Six-inch'),
                    icon: Icon(Icons.cut),
                  ),
                ],
                selected: <String>{_sandwichType},
                onSelectionChanged: (Set<String> newSelection) {
                  setState(() {
                    _sandwichType = newSelection.first;
                  });
                },
              ),
              const SizedBox(height: 20),

              TextField(
                controller: _noteController,
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  labelText: 'Add a note (e.g., "no onions")',
                ),
                onChanged: (value) => setState(() => _note = value),
              ),
              const SizedBox(height: 20),

              Row(
                children: [
                  StyledButton(
                    label: 'Add',
                    icon: Icons.add,
                    color: Colors.green,
                    onPressed: canAdd ? _increaseQuantity : null,
                  ),
                  const SizedBox(width: 10), // ✅ ADDED SPACING BETWEEN BUTTONS
                  StyledButton(
                    label: 'Remove',
                    icon: Icons.remove,
                    color: Colors.red,
                    onPressed: canRemove ? _decreaseQuantity : null,
                  ),
                ],
              ),

              const SizedBox(height: 20),

              if (_note.isNotEmpty)
                Text(
                  'Note: $_note',
                  style: const TextStyle(fontStyle: FontStyle.italic),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class StyledButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback? onPressed;

  const StyledButton({
    super.key,
    required this.label,
    required this.icon,
    required this.color,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ElevatedButton.icon(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: onPressed == null ? Colors.grey : color,
          foregroundColor: Colors.white,
        ),
        icon: Icon(icon),
        label: Text(label),
      ),
    );
  }
}

class OrderItemDisplay extends StatelessWidget {
  final int quantity;
  final String itemType;

  const OrderItemDisplay(this.quantity, this.itemType, {super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      '$quantity $itemType sandwich(es): ${'🥪' * quantity}',
      style: const TextStyle(fontSize: 18),
      textAlign: TextAlign.center,
    );
  }
}
