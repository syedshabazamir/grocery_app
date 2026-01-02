
import 'package:expense_app/screens/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';


void main() async{
  WidgetsFlutterBinding.ensureInitialized();
 await Firebase.initializeApp(
  options: FirebaseOptions(apiKey: "AIzaSyC68uABOaioOtDpHeBReyqR3s_eyV33U-M",
   appId: "1:1001220701530:android:ffab19ead06837f3ab4763",
    messagingSenderId: "1001220701530",
     projectId: "expenseapp-f4a6c"
     )
 );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      home: SplashScreen(),
    );
  }
}
