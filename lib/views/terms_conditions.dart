import 'package:doc_scanner/constant/app_colors.dart';
import 'package:flutter/material.dart';

class TermsConditionsScreen extends StatelessWidget {
  const TermsConditionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Terms & Conditions"),
        backgroundColor: AppColors.whiteSmoke,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Terms & Conditions",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              const Text(
                """Welcome to Doc Scanner App. By using this application, you agree to the following Terms & Conditions. 
Please read them carefully before using the app.

1. *Use of the Application*
   This app is designed to scan, save, and manage documents for personal or business use. You may not use the app for any illegal activities.

2. *User Responsibilities*
   You are responsible for the documents you scan and upload. The app does not verify the content of scanned documents.

3. *Data Storage & Privacy*
   All scanned documents are stored locally on your device unless you choose to share or upload them manually. 
   The app does NOT upload or store your documents on any external server.

4. *Permissions*
   The app requires access to:
   - Camera (for scanning documents)
   - Storage/Media (for saving scanned files)

   Denying these permissions may limit functionality.

5. *Sharing Documents*
   When you share a document using external apps (WhatsApp, Email, Drive, etc.), Doc Scanner is not responsible for privacy or security breaches caused by third-party apps.

6. *Limitations*
   The app cannot guarantee perfect scan quality or OCR accuracy.  
   Errors may occur depending on lighting, device camera quality, or document clarity.

7. *Updates*
   The app may receive updates that change or remove certain features. Your continued usage after updates means you agree to the updated terms.

8. *Liability*
   Doc Scanner App is not responsible for:
   - Data loss from device damage or reset  
   - Improper use of scanned documents  
   - Unauthorized sharing done by the user

9. *Termination*
   If you misuse the app or violate these terms, your access may be restricted or removed.

10. *Acceptance*
    By using this app, you confirm that you have read and accepted all the Terms & Conditions mentioned above.

If you have any questions, feel free to contact our support team.
""",
                style: TextStyle(fontSize: 16, height: 1.5),
              ),

              const SizedBox(height: 20),

              const Text(
                "Thank you for using Doc Scanner!",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
