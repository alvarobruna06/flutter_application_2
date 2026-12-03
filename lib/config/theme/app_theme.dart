import 'package:material_ui/material_ui.dart';

Color _customColor = Color.fromARGB(0, 23, 213, 238);

List<Color> _colorThemes = [
  _customColor,
  Color.fromARGB(255, 121, 55, 226),
  Colors.amberAccent,
  Colors.deepOrange,
  Color.fromARGB(255, 8, 69, 112),
  Colors.red,
];

class AppTheme {
  final int selectedColor;

  new({this.selectedColor = 0})
    : assert(selectedColor >= 0 && selectedColor <= _colorThemes.length - 1, 'El color debe estar entre 0 y $_colorThemes.length');

  ThemeData themeData() {
    return ThemeData(
      useMaterial3: false,
      colorSchemeSeed: _colorThemes[selectedColor],
    );
  }
}
