import 'package:doc_scanner/routes/routes.dart';
import 'package:doc_scanner/routes/routes_name.dart';
import 'package:doc_scanner/service/shared_pref_helper.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WelcomeScreen2 extends StatefulWidget {
  const WelcomeScreen2({super.key});

  @override
  State<WelcomeScreen2> createState() => _WelcomeScreen2State();
}

class _WelcomeScreen2State extends State<WelcomeScreen2> {
  SharedPreferences? preferences;

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      bool loginStatus = await SharedPrefHelper().getLogoinStatus();
      await Future.delayed(Duration(seconds: 2));

      if (loginStatus == true) {
        pushReplacementNamed(routeName: RoutesName.homescreen);
      } else {
        pushReplacementNamed(routeName: RoutesName.welcomescreen);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: InkWell(
        onTap: () {
          Navigator.pushNamed(context, RoutesName.welcomescreen); // ✅ FIXED
        },
        child: SizedBox(
          height: size.height,
          width: size.width,
          child: Image.asset(
            'assets/images/SplashScreen.png',
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }
}
