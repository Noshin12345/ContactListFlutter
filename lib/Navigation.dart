import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_14/test1.dart';
import 'package:flutter_14/widget/lifecycle.dart';
class navigation extends StatefulWidget {
  const navigation({super.key});

  @override
  State<navigation> createState() => _navigationState();
}

class _navigationState extends State<navigation> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>LifeCycle()));
            }, child: Text('Home')),
            SizedBox(height: 20,),
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>Test(name: 'Apple',price: 300, onTap: () {
                print(' Hello from home page');

              },)));
            }, child: Text('Test')),

            //Named Routes

            ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, '/login');
            }, child: Text('Login')),



            ElevatedButton(onPressed: (){
              Navigator.pushNamed(context, '/test2', arguments: {
                'name': 'Banana',
                'price' : 50,
                'onTap': (){
                  print('Named Routes');
                }
              });
            }, child: Text('Test with arg')),
          ],
        ),
      ),
    );
  }
}