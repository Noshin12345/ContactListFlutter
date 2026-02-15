import 'package:flutter/material.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('List View'),
      ),
      body: Column(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                Text('Hello'),
                SizedBox(
                  height: 20,
                ),
                Container(
                  color: Colors.red,
                  width: 100,
                  height: 100,
                ),
                SizedBox(
                  height: 100,
                  width: 100,
                ),
              ],
            ),
          ),

          /// ListView must be inside Expanded
          Expanded(
            child: ListView.builder(
              itemCount: 50,
              // mone rajhte hobe
              itemBuilder: (context, index) {
                // return Text(
                //   '12* $index = ${12 * index}',
                //   style: TextStyle(fontSize: 30),
                // );

                return Card(
                  color: Colors.greenAccent.shade200,
                  elevation: 5,
                  child: ListTile(
                    leading: Icon(Icons.phone),
                    trailing: Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    title: Text(
                      ' Noshin',
                      style: TextStyle(fontSize: 18),
                    ),
                    subtitle: Text('01869217748'),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
