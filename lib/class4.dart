import 'package:flutter/material.dart';

class class4 extends StatelessWidget {
  const class4({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController phonecontroller=TextEditingController();
    TextEditingController passwordcontroller=TextEditingController();


    return Scaffold(
     body: SafeArea(
       child: Padding(
         padding: const EdgeInsets.only(top: 40, left: 16, right: 16),
       child: Column(
         children: [
           TextField(
             controller: phonecontroller,
             keyboardType: TextInputType.phone,
             decoration: InputDecoration(
               hintText: 'Enter your number',
               hintStyle: TextStyle(
                 color: Colors.blue,
                   fontSize: 20
               ),
               prefixIcon: Icon(Icons.phone),
               suffixIcon: Icon(Icons.check) ,
               labelText: 'Phone number',
               labelStyle: TextStyle(
                 fontSize: 25,
                 color: Colors.black
               ),
               border: OutlineInputBorder(
                 borderRadius: BorderRadius.circular(10)
               ),
             ),
           ),
           SizedBox(
             height: 20,
           ),
           TextField(
             controller: passwordcontroller,
             obscureText: true,
             decoration: const InputDecoration(
               hintText: 'Enter Password',
               labelText: 'Password',
               prefixIcon: Icon(Icons.lock),
               suffixIcon: Icon(Icons.remove_red_eye),
             ),
           ),

           SizedBox(
             height: 10,
           ),
           ElevatedButton(
               onPressed: () {
                 if (phonecontroller.text.isEmpty) {
                   ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(content: Text('Please enter phone number')),
                   );
                 }
                 else if (phonecontroller.text.length != 11) {
                   ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(content: Text('Phone number must be 11 digits')),
                   );
                 }
                 else {
                   ScaffoldMessenger.of(context).showSnackBar(
                     SnackBar(content: Text('Submitted successfully')),
                     //phonecontroller.clear();
                   );
                 }
               },


               style: ElevatedButton.styleFrom(
                 backgroundColor: Colors.blue,
                 foregroundColor: Colors.white
               ),

         child: Text('submit')),
           SizedBox(
             height: 10,
           ),
           Container(
             alignment: Alignment.center,
             height: 50,
             width: 200,
             child: Text('Test Data'),

             decoration: BoxDecoration(
               color: Colors.pink,
               borderRadius: BorderRadius.circular(20),
               border: Border.all(
                 width: 5,
                 color: Colors.black
               ),
               boxShadow: [
                 BoxShadow(
                   color: Colors.grey.withOpacity(1),
                   offset: Offset(10, 10),
                   blurRadius: 8,
                 ),
                 BoxShadow(
                   color: Colors.blue.withOpacity(0.3),
                   offset: Offset(-5, -2),
                   blurRadius: 8,
                 ),
               ],


             ),
           ),
         ],
       ),
    ),
     ),
    );
  }
}
