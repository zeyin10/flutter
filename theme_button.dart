import 'package:flutter/material.dart';

class ThemeButton extends StatefulWidget {
  const ThemeButton({super.key, required this.changeThemeMode});

  final void Function(bool useLightMode) changeThemeMode;

  @override
  State<ThemeButton> createState() => _ThemeButtonState();
}

class _ThemeButtonState extends State<ThemeButton> {
  bool _isLight = true;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(_isLight ? Icons.dark_mode_outlined : Icons.light_mode_outlined),
      onPressed: () {
        setState(() {
          _isLight = !_isLight;
          widget.changeThemeMode(_isLight);
        });
      },
    );
  }
}
