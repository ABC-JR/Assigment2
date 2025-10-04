import 'package:flutter/material.dart';
import 'package:mindyour/screens/screemreset2.dart';
import 'package:mindyour/screens/screenregistration.dart';
import 'package:mindyour/screens/screenreset.dart';
import 'package:mindyour/screens/screensignin.dart';
import 'package:mindyour/screens/screenwelcome.dart';
import 'package:mindyour/screens/screenwelcomesecond.dart';



void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        '/':(context) => const ScreenWelcome()  ,
        '/secondpage':(context) => ScreenSecondwelcome() , 
        '/createpage' :(context) => Screenregistration() , 
        '/loginpage' :(context) => Screensignin() , 
        '/resetpage' :(context) => Screenreset() , 
         '/resetpage2' :(context) => Screenreset2() , 
      },
      initialRoute: '/',
    );
  }
}
