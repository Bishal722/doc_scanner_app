import 'package:doc_scanner/routes/routes.dart';
import 'package:doc_scanner/routes/routes_name.dart';
import 'package:flutter/material.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 260,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topRight: Radius.circular(25),
          bottomRight: Radius.circular(25),
        ),
      ),

      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
        decoration: const BoxDecoration(color: Colors.white),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset('assets/images/welcomelogo.png', height: 28),
                const SizedBox(width: 10),
                const Text(
                  "Scannerd",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.red,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 40),

            _drawerItem(
              title: "Contact",
              onTap: () {
                pushNamed(routeName: '/contact');
              },
            ),
            _drawerItem(
              title: "Terms & Conditions",
              onTap: () {
                pushNamed(routeName: RoutesName.termsconditions);
              },
            ),
            _drawerItem(
              title: "Privacy Policy",
              onTap: () {
                pushNamed(routeName: RoutesName.privacypolicy);
              },
            ),

            const Spacer(),

            Align(
              alignment: Alignment.bottomLeft,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.grey),
                onPressed: () => Navigator.pop(context),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _drawerItem({required String title, required VoidCallback onTap}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: onTap,
    );
  }
}
