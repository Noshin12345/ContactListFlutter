import 'package:flutter/material.dart';
import 'package:flutter_14/list_view.dart';

import '../city_card.dart';
import '../gridView.dart';
import 'Assignment1.dart';

class Navigationui extends StatefulWidget {
  const Navigationui({super.key});

  @override
  State<Navigationui> createState() => _NavigationuiState();
}

class _NavigationuiState extends State<Navigationui>
    with SingleTickerProviderStateMixin {

  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tabbar'),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(50),
          child: Container(
            color: Colors.grey,
            child: TabBar(
              controller: _tabController,
              indicator: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(15),
              ),
              indicatorPadding: const EdgeInsets.all(4),
              labelColor: Colors.white,
              unselectedLabelColor: Colors.deepPurple,
              tabs: const [
                Tab(icon: Icon(Icons.home), text: 'Home'),
                Tab(icon: Icon(Icons.favorite), text: 'Fav'),
                Tab(icon: Icon(Icons.settings), text: 'Settings'),
              ],
            ),
          ),
        ),
      ),

      body: TabBarView(
        controller: _tabController,
        children: [
          CityCard (
            img:
            'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTtdUhaC5rpDkzKbopf5UF90ccKowzRiYxE8A&s',
            CityName: 'Sylhet',
            ratting: '4.9',
          ),

        GridViewPage(),

          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: const [
              Image(
                image: NetworkImage(
                    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTtdUhaC5rpDkzKbopf5UF90ccKowzRiYxE8A&s'),
              ),
              SizedBox(height: 10),
              Text(
                'Custom UI',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ],
      ),

      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(color: Colors.blue),
              child: Column(
                children: const [
                  CircleAvatar(
                    radius: 42,
                    backgroundImage: NetworkImage(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQrN3fMD9X1_p5b6lRSCGcpDtH9BcgEOsEZLg&s',
                    ),
                  ),
                 
                  Text(
                    'Noshin Tasnim kHAN',
                    style:
                    TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    'noshintasnimkhan@gmail.com',
                    style: TextStyle(fontSize: 14),
                  ),
                ],
              ),
            ),

            ListTile(
              leading: const Icon(Icons.icecream_outlined),
              title: const Text('List-1'),
              onTap: () {},
            ),
            const Divider(),

            ListTile(
              title: const Text('List-2'),
              onTap: () {},
            ),
            const Divider(),

            ListTile(
              title: const Text('List-3'),
              onTap: () {},
            ),
            const Divider(),

            ListTile(
              title: const Text('List-4'),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
