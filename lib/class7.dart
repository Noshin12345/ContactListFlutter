import 'package:flutter/material.dart';


class class7 extends StatelessWidget {
  const class7({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
     appBar: AppBar(
      title: Text('Stack'),
),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
           Stack(
             children: [
               Container(
                 color: Colors.red,
                 height: 200,
                 width: 200,
               ),
               Positioned(
                 left: 10,
                 top: 10,
                 child: Container(
                   color: Colors.blue,
                   height: 180,
                   width: 180,
                 ),
               ),
               Positioned(
                 top: 30,
                 left: 30,
                 bottom: 30,
                 child: Container(
                   color: Colors.green,
                   height: 150,
                   width: 150,
                 ),
               ),

             ],
           ),
            SizedBox(
              height: 10,
            ),
            Stack(
              children: [
                Image.network(
                  'https://img.freepik.com/premium-vector/mobile_874723-99.jpg?semt=ais_hybrid&w=740&q=80',
                  height: 100,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Container(
                  height: 180,
                  color: Colors.black.withOpacity(.35),
                ),
                Row(
                  children: [
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Best Deal',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                    Spacer(),
                    IconButton(onPressed: (){},
                        icon: Icon(Icons.favorite_border, color: Colors.black,))
                  ],
                ),
                SizedBox(
                  height: 10,
                ),

              ],
            ),
            SizedBox(
              height: 10,
            ),
            Stack(
              children: [
                Image.network(
                  'https://img.freepik.com/premium-vector/mobile_874723-99.jpg?semt=ais_hybrid&w=740&q=80',
                  height: 100,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 20,
                  left: 20,
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius: BorderRadius.circular(10),
                    ),

                    child: ElevatedButton(onPressed: (){}, child: Text('Book Now',
                    style: TextStyle(
                      fontSize: 16
                    ),)),

                  ),
                ),
                SizedBox(
                  height: 10,
                ),

              ],
            )

          ],
        ),
      ),
    );
  }
}
