import 'package:flutter/material.dart';
import 'package:flutter_14/MoneymanagementProject.dart';
import 'package:flutter_14/Navigation.dart';
import 'package:flutter_14/UIComponent.dart';
import 'package:flutter_14/UIComponentandAnimation.dart';
import 'package:flutter_14/alert(Form Element).dart';
import 'package:flutter_14/bottomNav.dart';
import 'package:flutter_14/class4.dart';
import 'package:flutter_14/class6.dart';
import 'package:flutter_14/class7.dart';
import 'package:flutter_14/class_3.dart';
import 'package:flutter_14/class_5.dart';
import 'package:flutter_14/curd/crud.dart';
import 'package:flutter_14/gridView.dart';
import 'package:flutter_14/home.dart';
import 'package:flutter_14/list.dart';
import 'package:flutter_14/list_view.dart';
import 'package:flutter_14/test2.dart';
import 'package:flutter_14/widget/Assignment1.dart';
import 'package:flutter_14/widget/NavigationUI.dart';
import 'package:flutter_14/widget/assignment2.dart';
import 'package:flutter_14/widget/lifecycle.dart';
import 'package:flutter_14/widget/ui/task_home_page.dart';

import 'ContactList.dart';
import 'TouchandGesture.dart';

import 'drag.dart';


class MyAPP extends StatelessWidget {
  const MyAPP({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
    theme: ThemeData(
  brightness: Brightness.light,
      primaryColor: Colors.pink,
      primarySwatch: Colors.amber,
      scaffoldBackgroundColor: Colors.white,
elevatedButtonTheme: ElevatedButtonThemeData(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.blue,
    foregroundColor: Colors.black,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(8)//jkhane apply kori nai oikhane ase porbe
    )
  )
),
     /* appBarTheme: AppBarTheme(
        backgroundColor: Colors.green,
        centerTitle: true,
      ),*/
      textTheme: TextTheme(
       bodySmall: TextStyle(fontSize: 18)
      ),
      // 👇 TextField theme here
      inputDecorationTheme: InputDecorationTheme(
        hintStyle: TextStyle(
          color: Colors.blue,
          fontSize: 20,
        ),
        labelStyle: TextStyle(
          fontSize: 25,
          color: Colors.black,
        ),
        prefixIconColor: Colors.black,
        suffixIconColor: Colors.black,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
    ),
routes:
  {'/home' : (context)=>Home(),
    '/login' : (context)=>class_5(),
    '/nav' : (context)=>navigation(),
    '/bar' : (context) => Navigationui(),
    '/buttomnav': (context) => const BottomNav(),
    '/class6' : (context) => Class6(),
    '/management' : (context) => MoneyManagement(),
    '/ AssignmentScreen1' : (context) =>  AssignmentScreen(),
    '/contactlist' : (context) => ContactList(),
    '/task' : (context) => TaskHomePage(),


    '/crud' : (context) =>  Crud(),

    '/test2' : (context){
      final args = ModalRoute.of(context)!.settings.arguments as Map<String,dynamic>;
      return Test2(name: args['name'], price: args['price'], onTap: args['onTap']);

    }

  },

      initialRoute: '/crud',
    );
  }
}