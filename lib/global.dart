import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grc/services/app.service.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

const pageSpaceSm = 16.0;
const pageSpaceMd = 24.0;
const pageSpaceLg = 32.0;
const pageSpaceXl = 40.0;
const pageSpaceXxl = 50.0;

const double iconMd = 20;
const double iconLg = 22;

/// double xxxs = 2
const double xxxs = 2;

/// double xxs = 4
const double xxs = 4;

/// double xs = 8
const double xs = 8;

/// double sm = 16
const double sm = 16;

/// double md = 24
const double md = 24;

/// double lg = 32
const double lg = 32;

/// double xl = 40
const double xl = 40;

/// double xxl = 80
const double xxl = 80;

/// double xxxl = 120
const double xxxl = 120;

/// double fsXs = 10
const double fsXs = 10;

/// double fsSm = 12
const double fsSm = 12;

/// double fsMd = 14
const double fsMd = 14;

/// double fsLg = 18
const double fsLg = 18;

/// double fsXl = 24
const double fsXl = 24;

/// double fsXxl = 32
const double fsXxl = 32;

/// double fsXxxl = 40
const double listItemGap = 12;

/// double iconSize = 48
const double iconSize = 48;

/// double profileImageSize = 90
const double profileImageSize = 90;

/// SizedBox(width: xxs, height: xxs) = 2
const spaceXxxs = SizedBox(width: xxxs, height: xxxs);

/// SizedBox(width: xxs, height: xxs) = 4
const spaceXxs = SizedBox(width: xxs, height: xxs);

/// SizedBox(width: xs, height: xs) = 8
const spaceXs = SizedBox(width: xs, height: xs);

/// SizedBox(width: sm, height: sm) = 16
const spaceSm = SizedBox(width: sm, height: sm);

/// SizedBox(width: md, height: md) = 24
const spaceMd = SizedBox(width: md, height: md);

/// SizedBox(width: lg, height: lg) = 32
const spaceLg = SizedBox(width: lg, height: lg);

/// SizedBox(width: xl, height: xl) = 40
const spaceXl = SizedBox(width: xl, height: xl);

/// SizedBox(width: xxl, height: xxl) = 80
const spaceXxl = SizedBox(width: xxl, height: xxl);

/// SizedBox(width: xxxl, height: xxxl) = 120
const spaceXxxl = SizedBox(width: xxxl, height: xxxl);

// primaryColor
// primaryBackgroundColor
// primaryTextColor
// secondary

ColorScheme get colorScheme => Theme.of(AppService.instance.context).colorScheme;
Color get primary => colorScheme.primary;
Color get onPrimary => colorScheme.onPrimary;
Color get secondary => colorScheme.secondary;
Color get onSecondary => colorScheme.onSecondary;
Color get transparent => Colors.transparent;
Color get primaryContainer => colorScheme.primaryContainer;
Color get onPrimaryContainer => colorScheme.onPrimaryContainer;
Color get secondaryContainer => colorScheme.secondaryContainer;
Color get tertiaryContainer => colorScheme.tertiaryContainer;
Color get background => colorScheme.background;
Color get onBackground => colorScheme.onBackground;
Color get error => colorScheme.error;
Color get onError => colorScheme.onError;

Color get surface => colorScheme.surface;
Color get onSurface => colorScheme.onSurface;

TextTheme get textTheme => Theme.of(AppService.instance.context).textTheme;

TextStyle get titleMedium => textTheme.titleMedium!;
TextStyle get titleLarge => textTheme.titleLarge!;
TextStyle get bodyLarge => textTheme.bodyLarge!;
TextStyle get bodyMedium => textTheme.bodyMedium!;
TextStyle get bodySmall => textTheme.bodySmall!;

TextStyle get labelMedium => textTheme.labelMedium!;
TextStyle get labelLarge => textTheme.labelLarge!;
TextStyle get labelSmall => textTheme.labelSmall!;

// This can be used to check if the current theme is dark or light
final isDark = Theme.of(AppService.instance.context).brightness == Brightness.dark;

/// constant for user data key
const userDataKey = 'userDataKey';

SupabaseClient get supabase => Supabase.instance.client;

// constant for contact
// Please update with correct values
const contact = (
  email: 'withcenter@gmail.com',
  phone: '+XXXXXXXX',
);

const String logoImagePath = 'assets/images/logo.png';

const double registrationAppBarHeight = 230;

// TextStyle titleStyle = GoogleFonts.kalam(
//   fontSize: fsXl,
//   fontWeight: FontWeight.bold,
// );

TextStyle titleStyle = GoogleFonts.charmonman(
  fontSize: fsXl,
  fontWeight: FontWeight.bold,
);
