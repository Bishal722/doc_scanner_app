import 'package:carousel_slider/carousel_slider.dart';
import 'package:doc_scanner/constant/custome_button.dart';
import 'package:doc_scanner/routes/routes.dart';
import 'package:doc_scanner/routes/routes_name.dart';
import 'package:doc_scanner/service/shared_pref_helper.dart';
import 'package:flutter/material.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen> {
  List<String> list = [
    "Welcome to SmartDoc ScannerScan, Save & Share documents instantly,Your Digital Document PartnerFast, simple, powerful scanning.",
    "Your Digital Document PartnerFast, simple, powerful scanning. Scan Smarter, Work FasterAll your documents in one place.",
    "Scan Smarter, Work FasterAll your documents in one place, Welcome to SmartDoc ScannerScan, Save & Share documents instantly.",
  ];

  int currentIndex = 0;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: size.height,
            width: size.width,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/images/welcome.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),

          SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 60),
                Image.asset(
                  'assets/images/welcomelogo.png',
                  height: 100,
                  width: 154,
                ),
                const SizedBox(height: 10),
                const Text(
                  "Scannerd",
                  style: TextStyle(
                    color: Colors.red,
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 50),
                const Text(
                  "Welcome",
                  style: TextStyle(fontSize: 40, color: Colors.white),
                ),
                const SizedBox(height: 15),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20.0),
                  child: CarouselSlider(
                    options: CarouselOptions(
                      height: 130,
                      autoPlay: true,
                      enlargeCenterPage: true,
                      viewportFraction: 1.0,
                      onPageChanged: (index, reason) {
                        setState(() {
                          currentIndex = index;
                        });
                      },
                    ),
                    items: list
                        .map(
                          (item) => Text(
                            item,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              height: 1.5,
                              fontWeight: FontWeight.w400,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        )
                        .toList(),
                  ),
                ),
                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    list.length,
                    (index) => Container(
                      margin: const EdgeInsets.symmetric(horizontal: 5),
                      width: 10,
                      height: 10,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: currentIndex == index
                            ? Colors.red
                            : Colors.white,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 60),

                CustomeButton(
                  title: "Get Started!",

                  height: 60,
                  width: 340,

                  onPressed: () {
                    SharedPrefHelper().setLoginStatus();
                    pushNamedAndRemoveUntil(routeName: RoutesName.homescreen);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
