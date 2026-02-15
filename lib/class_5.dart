import 'package:flutter/material.dart';
import 'package:flutter_14/class_3.dart';

class class_5 extends StatelessWidget {
  const class_5({super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController phone= TextEditingController();
    TextEditingController password= TextEditingController();
    final formkey= GlobalKey<FormState>();

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Form(
          key: formkey,
        child: Column(
          children: [
          Image.network('https://img.freepik.com/premium-vector/mobile_874723-99.jpg?semt=ais_hybrid&w=740&q=80',
          height: 100,
          width: 200,),

        Image.asset('assets/01.jpg',
        height: 100,
        width: 250),
            Text('Login with phone and passwords',
               style: Theme.of(context).textTheme.headlineMedium),


            SizedBox(
              height: 10,
            ),
            TextFormField(
              controller: phone,
              decoration: InputDecoration(
                hintText: 'Phone number',
                border: OutlineInputBorder()
              ),
              validator: (value){
                if(value==null || value.isEmpty){
                  return 'Please enter ur phone number';
                }
                else if(value.length!=11){
                  return 'Please enter ur correct phone number';
                }
                else{
                  return null;
                }
              },
            ),

            SizedBox(
              height: 10,
            ),
            TextFormField(
              controller: password,
              obscureText: true,// likha doted korar jonno
              decoration: InputDecoration(
                  hintText: 'Password',
                  border: OutlineInputBorder()
              ),
    validator: (value) {
      if (value == null || value.isEmpty) {
        return 'Please enter ur passwords';
      }
      else if (value.length <= 6) {
        return 'Please password must be at least 6 characters';
      }
      else {
        return null;
      }
    }
            ),
            SizedBox(
              height: 10,
            ),

            SizedBox(
             width: 300 ,

            child: ElevatedButton(


                onPressed: (){

if(formkey.currentState!.validate()){
//ScaffoldMessenger.of(context).showSnackBar(
 //SnackBar(content: Text('Login Sucess')));
//sob correct hole
  Navigator.pushReplacement(
    context,
    MaterialPageRoute(
      builder: (context) => class_3(
    )));




}
                }, child: Text('Log in'))
            ),
            SizedBox(
                width: 300 ,

                child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        foregroundColor: Colors.white

                    ),

                    onPressed: (){

                      if(formkey.currentState!.validate()){
//ScaffoldMessenger.of(context).showSnackBar(
                        //SnackBar(content: Text('Login Sucess')));
//sob correct hole
                        Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                                builder: (context) => class_3(
                                )));




                      }
                    }, child: Text('Log in'))
            ),
            Stack(
              children: [
                CircleAvatar(
                  radius: 78, // outer circle (border)
                  backgroundColor: Colors.blue,
                  child: CircleAvatar(
                    radius: 75, // image circle
                    backgroundImage: NetworkImage(
                      "https://png.pngtree.com/png-clipart/20201029/ourmid/pngtree-positive-red-circle-clipart-png-image_2382066.jpg",
                    ),
                  ),
                ),

                Positioned(
                  bottom: 10,
                  right: 10,
                  child: Container(
                    width: 20,
                    height: 20,
                    decoration: const BoxDecoration(
                      color: Colors.green,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            )


          ],
        ),
      ),
      )
    );
  }
}
