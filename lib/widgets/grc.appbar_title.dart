import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grc/global.dart';

class GrcAppBarTitle extends StatelessWidget {
  const GrcAppBarTitle({super.key, this.title});

  final String? title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title ?? 'Title',
      style: GoogleFonts.charmonman(
        fontSize: fsXl,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
