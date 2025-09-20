import 'package:flutter/material.dart';
import 'package:mset_application_app/resources/color_manager.dart';
import 'package:mset_application_app/utils/shared_perfs_util.dart';
import 'package:mset_application_app/widgets/spinning_text_animation.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  String? token;
  SharedPrefsUtil _prefsUtil = SharedPrefsUtil();
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    goToNextPage();
  }

  Future<void> goToNextPage() async {
    token = await _prefsUtil.getData('token');
    await Future.delayed(const Duration(seconds: 8), () async {
      if (!mounted) return;
      token == null
          ? Navigator.pushNamedAndRemoveUntil(
            context,
            '/login',
            (route) => false,
          )
          : Navigator.pushNamedAndRemoveUntil(
            context,
            '/home',
            (route) => false,
          );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorManager.primary,
      body: Center(child: SpinningTextAnimation()),
    );
  }
}
