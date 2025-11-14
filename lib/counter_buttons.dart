import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'counter_provider.dart';

/*class CounterButtons extends StatelessWidget {
  final VoidCallback increment;
  final VoidCallback decrement;

  const CounterButtons({
    super.key,
    required this.increment,
    required this.decrement,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(onPressed: decrement, icon: const Icon(Icons.remove)),
        const SizedBox(width: 16),
        IconButton(onPressed: increment, icon: const Icon(Icons.add)),
      ],
    );
  }
}
*/

class CounterButtons extends StatelessWidget {
  const CounterButtons({super.key});

  @override
  Widget build(BuildContext context) {
    // Se obtiene el provider sin escuchar cambios.
    final counter = context.read<CounterProvider>();

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          onPressed: counter.decrement,
          icon: const Icon(Icons.remove),
        ),
        const SizedBox(width: 16),
        IconButton(onPressed: counter.increment, icon: const Icon(Icons.add)),
      ],
    );
  }
}