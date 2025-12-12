import 'package:permission_handler/permission_handler.dart';

Future<void> requestCameraPermission() async {
  var status = await Permission.camera.request();
  if (status.isGranted) {
    print("Camera permission granted");
    // Proceed with camera functionality
  } else if (status.isDenied) {
    print("Camera permission denied");
    // Handle denial gracefully
  } else if (status.isPermanentlyDenied) {
    print("Camera permission permanently denied");
    openAppSettings(); // Redirect user to app settings
  }
}
