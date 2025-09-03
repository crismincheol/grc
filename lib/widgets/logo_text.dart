import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grc/global.dart';
import 'package:grc/services/translation.service.dart';

class LogoText extends StatelessWidget {
  const LogoText({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      appName,
      style: GoogleFonts.charmonman(fontSize: fsXxl, color: Colors.white),
    );
  }
}
