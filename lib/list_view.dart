import 'package:flutter/material.dart';

class list_view extends StatelessWidget {
  const list_view({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(' Res Widget'),
      ),
      body: Column(
        children: [
          Text(
            'hello Test',
            style: TextStyle(fontSize: 25),
          ),
          SizedBox(height: 20),

          Container(
            height: 100,
            width: 100,
            color: Colors.red,
          ),

          /// 1st List (UNCHANGED)
          Container(
            height: 200,
            color: Colors.blue,
            // all possible space nibe
            child: ListView.builder(
              itemCount: 5,
              // mone rajhte hobe
              itemBuilder: (context, index) {
                return _noshinTile();
              },
            ),
          ),

          Divider(
            height: 50,
            color: Colors.red,
            thickness: 10,
          ),

          /// 2nd List (EXPANDED - SAME CONTENT)
          Expanded(
            // all possible space nibe
            child: Container(
              color: Colors.purple,
              child: ListView.builder(
                itemCount: 20,
                // mone rajhte hobe
                itemBuilder: (context, index) {
                  return _noshinTile();
                },
              ),
            ),
          ),

          /// 3rd List (Flexible - SAME CONTENT)
          Flexible(
            fit: FlexFit.tight,
            child: Container(
              color: Colors.orange,
              child: ListView.builder(
                itemCount: 50,
                // mone rajhte hobe
                itemBuilder: (context, index) {
                  return _noshinTile();
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// same card design for all lists
  Widget _noshinTile() {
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
  }
}
