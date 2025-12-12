import 'package:doc_scanner/models/document_model.dart' show DocumentModel;
import 'package:doc_scanner/objectbox.g.dart';
import 'package:doc_scanner/routes/routes.dart';
import 'package:doc_scanner/routes/routes_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

late final Store store;
late final Box<DocumentModel> documentModel;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  store = await openStore();
  documentModel = store.box<DocumentModel>();
  runApp(const MyApp());
}

GlobalKey<NavigatorState> navigationkey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(430, 932),
      minTextAdapt: true,
      splitScreenMode: true,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        navigatorKey: navigationkey,
        initialRoute: RoutesName.welcomescreen2,
        onGenerateRoute: OngenerateRoutes.onGenerateRoute,
      ),
    );
  }
}
