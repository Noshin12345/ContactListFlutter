import 'package:flutter/material.dart';

class assignment1 extends StatelessWidget {

  const assignment1({super.key});

  @override
  Widget build(BuildContext context) {
    List<Map<String, String>> treding = [

      {
        'img':
        'https://media-cdn.tripadvisor.com/media/photo-s/1b/4e/60/58/cox-s-bazar-is-a-town.jpg',
        'name': 'Coxs Bazar',
        'rating': '5.0',
      },
      {
        'img':
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTtdUhaC5rpDkzKbopf5UF90ccKowzRiYxE8A&s',
        'name': 'Sylhet',
        'rating': '4.9',
      },
      {
        'img':
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTfNM4LMuqtVyxu8qOWbFXvVq9ig2qNcCb4PQ&s',
        'name': 'Saint Martin',
        'rating': '4.7',
      },
      {
        'img':
        'https://upload.wikimedia.org/wikipedia/commons/thumb/2/23/Sundarban_Tiger.jpg/1200px-Sundarban_Tiger.jpg',
        'name': 'Sundarbans',
        'rating': '4.6',
      },
      {
        'img':
        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQTncd6NrDxtjj2CXKZUFbQWQ_CVKs2E_G9wg&s',
        'name': 'Rangamati',
        'rating': '4.8',
      },
      {
        'img':
        'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1c/Buddha_Dhatu_Jadi_06.jpg/1200px-Buddha_Dhatu_Jadi_06.jpg',
        'name': 'Bandarban',
        'rating': '4.9',
      },
    ];
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Top Image Section
              Stack(
                children: [
                  Image.network(
                    'https://media.istockphoto.com/id/119926339/photo/resort-swimming-pool.jpg?s=612x612&w=0&k=20&c=9QtwJC2boq3GFHaeDsKytF4-CavYKQuy1jBD2IRfYKc=',
                    height: 300,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                  Positioned(
                    top: 110,
                    left: 20,
                    child: Text(
                      'Explore the world',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 160,
                    left: 20,
                    right: 20,
                    child: Material(
                      elevation: 6,
                      borderRadius: BorderRadius.circular(10),
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search here....',
                          prefixIcon: Icon(Icons.search),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              // Section Title
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Top Destination',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              SizedBox(height: 10),

              // First Row of Destinations
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: _destinationCard(
                          'https://static.independent.co.uk/2025/04/25/13/42/iStock-1498516775.jpg?width=1200&height=1200&fit=crop',
                          'Paris'),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: _destinationCard(
                          'https://images.unsplash.com/photo-1507525428034-b723cf961d3e?fit=crop&w=600&h=400',
                          'London'),
                    ),
                  ),
                ],
              ),

              // Second Row of Destinations
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: _destinationCard(
                          'https://content.r9cdn.net/rimg/dimg/c9/06/8d4fe0d8-city-28030-164fcc85915.jpg?width=1366&height=768&xhint=1477&yhint=1081&crop=true',
                          'Dhaka'),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: _destinationCard(
                          'https://dynamic-media-cdn.tripadvisor.com/media/photo-o/0b/71/47/1b/dusk-harbour-view.jpg?w=900&h=500&s=1',
                          'Sidney'),
                    ),
                  ),
                ],
              ),

              SizedBox(height: 20),

              // Trending Packages Section
              // Trending Packages Section
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Trending Packages',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: treding.length,
                itemBuilder: (context, index) {
                  return _trendingTile(treding[index]);
                },
              ),


              // Fixed height ListView instead of Expanded
            ],
          ),
        ),
      ),
    );
  }

  // ================= Destination Card =================
  static Widget _destinationCard(String imageUrl, String name) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 4,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.network(
              imageUrl,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          Positioned(
            bottom: 10,
            right: 10,
            child: Container(
              padding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black54,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                name,
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= Trending Tile =================
  static Widget _trendingTile(Map<String, String> item) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.network(
                item['img']!,
                height: 80,
                width: 80,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['name']!,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.star,
                          color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(item['rating']!),
                    ],
                  ),
                ],
              ),
            ),
            ElevatedButton(
              onPressed: () {},
              child: const Text('Book'),
            )
          ],
        ),
      ),
    );
  }
}
