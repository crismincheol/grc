import 'package:flutter/material.dart';

class Menu {
  final Widget icon;
  final String label;
  final Key key;
  final Function() onTap;
  Menu({
    required this.icon,
    required this.label,
    required this.key,
    required this.onTap,
  });
}
