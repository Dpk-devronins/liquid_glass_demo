import 'package:flutter/foundation.dart';
import 'package:liquid_glass_demo/constants.dart';
import 'package:liquid_glass_renderer/liquid_glass_renderer.dart';

class LiquidGlassController extends ChangeNotifier {
  LiquidGlassSettings _settings;

  LiquidGlassController({
    LiquidGlassSettings? initialSettings,
  }) : _settings = initialSettings ?? getLiquidGlassSettings();

  LiquidGlassSettings get settings => _settings;

  void updateSettings(LiquidGlassSettings newSettings) {
    _settings = newSettings;
    notifyListeners();
  }
}
