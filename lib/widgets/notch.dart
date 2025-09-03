import 'package:flutter/material.dart';

class Notch extends StatelessWidget {
  const Notch({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        key: const Key('Notch'),
        width: 32,
        height: 4,
        decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onSurface,
            borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}
