import 'package:flutter/material.dart';

class GridViewPage extends StatelessWidget {
  const GridViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Grid view'),
      ),

      // ================= FIRST BODY (COMMENTED) =================
      /*
      body: GridView.count(
        crossAxisCount: 2,
        crossAxisSpacing: 5,
        mainAxisSpacing: 5,
        children: [
          Container(color: Colors.blue),
          Container(color: Colors.red),
          Container(color: Colors.orange),
          Container(color: Colors.yellow),
          Container(color: Colors.blue),
          Container(color: Colors.lightBlueAccent),

          Stack(
            children: [
              Image.network(
                'https://img.freepik.com/premium-vector/mobile_874723-99.jpg',
                height: 100,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
              Positioned(
                top: 20,
                left: 20,
                child: ElevatedButton(
                  onPressed: () {},
                  child: const Text('Book Now'),
                ),
              ),
            ],
          ),
        ],
      ),
      */
      // ==========================================================

      // ================= SECOND BODY (ACTIVE) ===================
      body: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 0,
          mainAxisSpacing: 10,
        ),
        itemCount: 20,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                // ===== ITEM TEXT (CARD ER BAIRE) =====
                Text(
                  'Item $index',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                // ===== CARD VIEW =====
                /*
      Card(
        elevation: 10,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(25),
        ),
        color: Colors.red,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_cart,
              color: Colors.white,
              size: 30,
            ),
            const SizedBox(height: 6),
            Text(
              'Item $index',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
      */

                Card(
                  elevation: 10,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: const [
                        Icon(
                          Icons.shopping_cart,
                          size: 30,
                        ),
                        SizedBox(width: 10),

                      ],
                    ),
                  ),
                ),
              ],
            ),
          );

        },
      ),
      // ==========================================================
    );
  }
}
