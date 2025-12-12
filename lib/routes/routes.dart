import 'package:doc_scanner/main.dart';
import 'package:doc_scanner/models/document_model.dart';
import 'package:doc_scanner/routes/routes_name.dart';
import 'package:doc_scanner/views/contact.dart';
import 'package:doc_scanner/views/home_screen.dart';
import 'package:doc_scanner/views/pdf_viewer.dart';
import 'package:doc_scanner/views/privacy_policy.dart';
import 'package:doc_scanner/views/terms_conditions.dart';
import 'package:doc_scanner/views/welcome_screen.dart';
import 'package:doc_scanner/views/welcome_screen2.dart';
import 'package:flutter/material.dart';

class OngenerateRoutes {
  static Route<dynamic>? onGenerateRoute(RouteSettings settings) {
    final args = settings.arguments;
    switch (settings.name) {
      case RoutesName.homescreen:
        return MaterialPageRoute(builder: (context) => HomeScreen());
      case RoutesName.welcomescreen:
        return MaterialPageRoute(builder: (context) => WelcomeScreen());
      case RoutesName.welcomescreen2:
        return MaterialPageRoute(builder: (context) => WelcomeScreen2());

      case RoutesName.pdfviewer:
        return MaterialPageRoute(
          builder: (context) => PdfViewer(documentModel: args as DocumentModel),
        );
      case RoutesName.contact:
        return MaterialPageRoute(builder: (context) => ContactScreen());
      case RoutesName.termsconditions:
        return MaterialPageRoute(builder: (context) => TermsConditionsScreen());
      case RoutesName.privacypolicy:
        return MaterialPageRoute(builder: (context) => PrivacyPolicyScreen());
      default:
        return null;
    }
  }
}

Future<Object?> pushNamed({required String routeName, Object? arguments}) {
  return navigationkey.currentState!.pushNamed(routeName, arguments: arguments);
}

Future<Object?> pushNamedAndRemoveUntil({
  required String routeName,
  Map? arguments,
}) {
  return navigationkey.currentState!.pushNamedAndRemoveUntil(
    routeName,
    (route) => false,
    arguments: arguments,
  );
}

Future<Object?> pushReplacementNamed({
  required String routeName,
  Map? arguments,
}) {
  return navigationkey.currentState!.pushReplacementNamed(
    routeName,
    arguments: arguments,
  );
}

void pop({required String routeName, Map? result}) {
  if (navigationkey.currentState!.canPop()) {
    navigationkey.currentState!.pop(result);
  }
}
