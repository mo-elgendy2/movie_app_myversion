part of 'color_key.dart';

Map<String, Color> darkModeColor = {
  ColorKey.reverseColor: Colors.white,
  ColorKey.primaryColor: Color(0xFF252932),
  ColorKey.secondaryColor: Color(0xFF3A3F47),
  ColorKey.thirdColor: Color(0xFF428AE2),
  ColorKey.lightColor: Color.fromARGB(255, 194, 194, 194),
  ColorKey.ratingColor: Color(0xFFFF8700),
};

Map<String, Color> lightModeColor = {
  ColorKey.reverseColor: Colors.black,
  ColorKey.primaryColor: const Color(0xFFF5F5F5),
  ColorKey.secondaryColor: const Color(0xFFE0E0E0),
  ColorKey.thirdColor: const Color(0xFF428AE2),
  ColorKey.lightColor: const Color(0xFF888888),
  ColorKey.ratingColor: Color(0xFFFF8700),
};
