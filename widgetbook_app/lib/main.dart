import 'package:flutter/material.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_app/main.directories.g.dart';
import 'package:widgetbook_test/appthemes.dart';

void main() {
  runApp(const MainApp());
}

@App()
class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Widgetbook.material(
      directories: directories,
      addons: [
        ZoomAddon(),
        AlignmentAddon(),
        TextScaleAddon(),
        ViewportAddon([
          ...WindowsViewports.all,
          ...LinuxViewports.all,
          ...MacosViewports.all,
          ...IosViewports.all,
          ...AndroidViewports.all,
        ]),
        MaterialThemeAddon(
          themes: [
            WidgetbookTheme(name: 'Light', data: AppThemes.lightTheme),
            WidgetbookTheme(name: 'Dark', data: AppThemes.darkTheme),
          ],
        ),
      ],
    );
  }
}
