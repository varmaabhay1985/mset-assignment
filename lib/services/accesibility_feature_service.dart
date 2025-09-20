import 'package:flutter/material.dart';

import 'package:android_intent_plus/android_intent.dart';
import 'package:android_intent_plus/flag.dart';
import 'package:flutter/semantics.dart';

class AccessibilityHelper {
  static Future<void> openAccessibilitySettings() async {
    const intent = AndroidIntent(
      action: 'android.settings.ACCESSIBILITY_SETTINGS',
    );
    await intent.launch();
  }

  static bool isScreenReaderActive() {
    final features = SemanticsBinding.instance.accessibilityFeatures;
    return features.accessibleNavigation;
  }
}
