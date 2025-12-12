import 'package:doc_scanner/constant/app_colors.dart';
import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Privacy Policy"),
        backgroundColor: AppColors.whiteSmoke,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Privacy Policy",
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              const Text(
                """Your privacy is important to us. This Privacy Policy explains how the Doc Scanner App handles and protects your information.

1. *Data Collection*
   The app does NOT collect, store, or upload any personal information on external servers.
   All scanned documents and data remain stored *locally on your device*.

2. *Camera Usage*
   The camera is used ONLY to scan documents.  
   We do not store your camera images anywhere outside your device.

3. *Storage Access*
   Storage permission is used to:
   - Save scanned PDF files
   - Read files when you view or share them
   
   The app does NOT access any files other than the ones created by you through the app.

4. *No Third-Party Tracking*
   Doc Scanner does not integrate any third-party analytics, ads, or tracking tools that monitor your usage.

5. *Document Sharing*
   When you manually share a PDF using WhatsApp, Email, Drive, or other apps:
   - The document is shared directly via your device
   - We do NOT keep any shared files
   - We are not responsible for third-party app data handling

6. *Security*
   Since your documents remain stored locally:
   - No one except you has access to them  
   - App developers cannot view, read, or extract your files  
   - We recommend keeping your device secure with a password/lock

7. *User Control*
   You have full control over:
   - What documents to save  
   - What to delete  
   - What to share  

   The app never automatically uploads or backs up your documents.

8. *Children’s Privacy*
   The app does not target children under 13 and does not collect any information knowingly.

9. *Policy Updates*
   We may update the Privacy Policy as needed. Continued usage means you accept the updated policy.

10. *Contact Us*
    If you have any concerns or questions about privacy, feel free to contact us:
    Email: support@docscanner.com

Thank you for trusting Doc Scanner App.
""",
                style: TextStyle(fontSize: 16, height: 1.5),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
