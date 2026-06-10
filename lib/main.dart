import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get.dart';
import 'package:zommato_user_app/Module/authentication/signup_view.dart';
import 'package:zommato_user_app/routes/app_pages.dart';
import 'package:zommato_user_app/routes/app_routes.dart';
import 'firebase_options.dart';
import 'package:get_storage/get_storage.dart';
void main()async {
  WidgetsFlutterBinding.ensureInitialized();
await GetStorage.init();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final user =  FirebaseAuth.instance.currentUser;

    return GetMaterialApp(
      defaultTransition: Transition.cupertino,transitionDuration: Duration(milliseconds: 500),
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: ThemeMode.dark,
      title: "Authentication",
      getPages:AppPages.routes,
      initialRoute:user != null? AppRoutes.NAVI:AppRoutes.SIGNUP
    );
  }
}