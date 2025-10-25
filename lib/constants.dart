import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';

// Tanzanian product demo images
const productDemoImg1 =
    "https://i.imgur.com/CGCyp1d.png"; // Will be replaced with Tanzanian products
const productDemoImg2 =
    "https://i.imgur.com/AkzWQuJ.png"; // Will be replaced with Tanzanian products
const productDemoImg3 =
    "https://i.imgur.com/J7mGZ12.png"; // Will be replaced with Tanzanian products
const productDemoImg4 =
    "https://i.imgur.com/q9oF9Yq.png"; // Will be replaced with Tanzanian products
const productDemoImg5 =
    "https://i.imgur.com/MsppAcx.png"; // Will be replaced with Tanzanian products
const productDemoImg6 =
    "https://i.imgur.com/JfyZlnO.png"; // Will be replaced with Tanzanian products

// End demo images

// Font constants
const grandisExtendedFont = "Grandis Extended";
const plusJakartaFont = "Plus Jakarta";

// Winga Brand Colors
// Primary Colors
const Color primaryColor = Color(0xFF00A651); // Winga Green
const Color whiteColor = Colors.white;
const Color blackColor = Color(0xFF212121);

// Material color palette for theming
const MaterialColor primaryMaterialColor =
    MaterialColor(0xFF00A651, <int, Color>{
  50: Color(0xFFE8F5E9), // lightGreenColor
  100: Color(0xFFB3E6CB),
  200: Color(0xFF80D6A9),
  300: Color(0xFF4DC687),
  400: Color(0xFF26B96D),
  500: Color(0xFF00A651), // primaryColor
  600: Color(0xFF009E4A),
  700: Color(0xFF009540),
  800: Color(0xFF008C37),
  900: Color(0xFF007B27),
});

// Secondary Colors
const Color lightGreenColor = Color(0xFFE8F5E9);
const Color blueColor = Color(0xFF2196F3);
const Color orangeColor = Color(0xFFFF9800);
const Color redColor = Color(0xFFF44336);

// Neutral Colors (Grays)
const Color gray100Color = Color(0xFFF5F5F5);
const Color gray200Color = Color(0xFFEEEEEE);
const Color gray300Color = Color(0xFFE0E0E0);
const Color gray400Color = Color(0xFFBDBDBD);
const Color gray500Color = Color(0xFF9E9E9E);
const Color gray600Color = Color(0xFF757575);
const Color gray700Color = Color(0xFF616161);

// Legacy color system (keeping for backward compatibility)
const Color blackColor80 = Color(0xFF45454B);
const Color blackColor60 = Color(0xFF737378);
const Color blackColor40 = Color(0xFFA2A2A5);
const Color blackColor20 = Color(0xFFD0D0D2);
const Color blackColor10 = Color(0xFFE8E8E9);
const Color blackColor5 = Color(0xFFF3F3F4);

const Color whileColor80 = Color(0xFFCCCCCC);
const Color whileColor60 = Color(0xFF999999);
const Color whileColor40 = Color(0xFF666666);
const Color whileColor20 = Color(0xFF333333);
const Color whileColor10 = Color(0xFF191919);
const Color whileColor5 = Color(0xFF0D0D0D);

const Color greyColor = Color(0xFFB8B5C3);
const Color lightGreyColor = Color(0xFFF8F8F9);
const Color darkGreyColor = Color(0xFF1C1C25);

// Trust Badge Colors
const Color verifiedColor = primaryColor;
const Color escrowColor = Color(0xFF4CAF50);
const Color secureColor = blueColor;
const Color authenticColor = orangeColor;
const Color trustedColor = primaryColor;

// Status Colors
const Color successColor = Color(0xFF2ED573);
const Color warningColor = Color(0xFFFFBE21);
const Color errorColor = redColor;
const Color purpleColor = primaryColor; // Changed to Winga green

// Spacing constants based on 8px grid
const double spacingXs = 4.0;
const double spacingSm = 8.0;
const double spacingMd = 16.0;
const double spacingLg = 24.0;
const double spacingXl = 32.0;
const double spacingXxl = 48.0;

// UI Constants
const double defaultPadding = 16.0;
const double defaultBorderRadious = 8.0; // Updated to match style guide
const Duration defaultDuration = Duration(milliseconds: 300);

// Form Validators
final passwordValidator = MultiValidator([
  RequiredValidator(errorText: 'Password is required'),
  MinLengthValidator(8, errorText: 'password must be at least 8 digits long'),
  PatternValidator(r'(?=.*?[#?!@$%^&*-])',
      errorText: 'passwords must have at least one special character')
]);

final emaildValidator = MultiValidator([
  RequiredValidator(errorText: 'Email is required'),
  EmailValidator(errorText: "Enter a valid email address"),
]);

const pasNotMatchErrorText = "passwords do not match";
